;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
;
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
;
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;
; Created By: Travis Berthelot
;
; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDGameLayer extends MultiPlayerGameLayer
; jfield GDGameLayer stringUtil frameUtil scaleFactorFactory SCALE_FACTOR SCALE_FACTOR2 quarterWidth quarterHeight combatBaseBehaviorP initIndexedAnimationInterfaceArrayP indexedAnimationInterfaceArrayP resetAnimationBehavior velocityInterface realX realY dimensionalBehavior gameLayerList gameLayerDestroyedList behaviorList rectangleArrayOfArrays linkedGDGameLayerList tileSurfaces spriteMask maskSource assignment maskAssignment bitmapText rectanglePath strokeSurface abilities score viewControl field fieldMask barMaximum barValue scrollView buttonEffect styledText pathOverlay emitters tiledImage mirrored unitWidth fullWidth panelMargins panelTiled textureOffsetX textureOffsetY worldImage recolorizer skeleton tiledScene grid pathFrame pathOriginX pathOriginY hasPathBox pathLeft pathTop pathRight pathBottom sliderAngle viewOriginX renderView lightMap selector minimap chatBubble viewOriginY viewZoom spriteRasterWidth spriteRasterHeight projectWidth titleMenu upgradePicker gamepadTester weaponHud characterSelector questPanel gameOverDialog dialogueBox transition dialog shop floatingLabel sceneLayerVisible gdObject primitiveDrawing scalableProcessor moveProcessor processor velocityBehavior centeredTextBox textChangeListener placementX placementY hasPlacement timedAnimation animationPaused pausedFrame singleFrameElapsed singleFrameDuration textEntryActive textEntryValue
; jreflect GDGameLayer stringUtil:20:StringUtil frameUtil:20:FrameUtil scaleFactorFactory:18:ScaleFactorFactory SCALE_FACTOR:20:int SCALE_FACTOR2:20:int quarterWidth:20:int quarterHeight:20:int combatBaseBehaviorP:20:CombatBaseBehavior initIndexedAnimationInterfaceArrayP:20:IndexedAnimation[] indexedAnimationInterfaceArrayP:4:IndexedAnimation[] resetAnimationBehavior:18:ResetAnimationBehavior velocityInterface:20:VelocityProperties realX:4:long realY:4:long dimensionalBehavior:18:GDTwodBehavior gameLayerList:20:BasicArrayList gameLayerDestroyedList:20:BasicArrayList behaviorList:20:BasicArrayList rectangleArrayOfArrays:17:Rectangle[][] linkedGDGameLayerList:17:BasicArrayList tileSurfaces:1:int[] spriteMask:2:GDGameLayer maskSource:2:boolean assignment:2:int maskAssignment:2:int bitmapText:1:GDBitmapText rectanglePath:1:GDRectanglePath strokeSurface:1:GDStrokeSurface abilities:1:GDAbilityBar score:2:double viewControl:1:GDViewControl field:1:GDMarchingField fieldMask:1:GDMarchingField barMaximum:2:int barValue:2:double scrollView:1:GDScrollView buttonEffect:1:GDButtonEffect styledText:2:GDRichText pathOverlay:1:GDPathMotion emitters:1:GDParticleEmitter[] tiledImage:1:boolean mirrored:2:boolean unitWidth:2:int fullWidth:2:int panelMargins:2:int[] panelTiled:2:boolean textureOffsetX:1:double textureOffsetY:1:double worldImage:1:GDWorldImage[] recolorizer:65:GDRecolorizer skeleton:1:GDSkeletalSprite tiledScene:1:GDTiledScene grid:1:GDMutableGrid pathFrame:2:boolean pathOriginX:2:double pathOriginY:2:double hasPathBox:2:boolean pathLeft:2:double pathTop:2:double pathRight:2:double pathBottom:2:double sliderAngle:2:int viewOriginX:1:int renderView:1:GDRenderView lightMap:1:GDLightMap selector:1:GDLevelSelector minimap:1:GDMinimap chatBubble:1:GDChatBubble viewOriginY:1:int viewZoom:1:double spriteRasterWidth:18:int spriteRasterHeight:18:int projectWidth:2:boolean titleMenu:1:GDTitleMenu upgradePicker:1:GDUpgradePicker gamepadTester:1:GDGamepadTester[] weaponHud:1:GDWeaponHud characterSelector:1:GDCharacterSelector questPanel:1:Panel gameOverDialog:1:GDGameOverDialog dialogueBox:1:GDDialogueBox transition:1:GDFlashTransition[] dialog:1:GDSettingsDialog shop:1:GDShopDialog floatingLabel:1:String sceneLayerVisible:65:boolean gdObject:1:GDObject primitiveDrawing:1:Animation scalableProcessor:4:ScalableBaseProcessor moveProcessor:4:Processor processor:4:Processor velocityBehavior:1:VelocityBehaviorBase centeredTextBox:2:boolean textChangeListener:2:TextChangeListener placementX:2:int placementY:2:int hasPlacement:2:boolean timedAnimation:2:int animationPaused:1:boolean pausedFrame:2:int singleFrameElapsed:2:long singleFrameDuration:2:int textEntryActive:1:boolean textEntryValue:1:String
; jprim GDGameLayer SCALE_FACTOR SCALE_FACTOR2 quarterWidth quarterHeight realX realY maskSource assignment maskAssignment score barMaximum barValue tiledImage mirrored unitWidth fullWidth panelTiled textureOffsetX textureOffsetY pathFrame pathOriginX pathOriginY hasPathBox pathLeft pathTop pathRight pathBottom sliderAngle viewOriginX viewOriginY viewZoom spriteRasterWidth spriteRasterHeight projectWidth sceneLayerVisible centeredTextBox placementX placementY hasPlacement timedAnimation animationPaused pausedFrame singleFrameElapsed singleFrameDuration textEntryActive
; jfref GDGameLayer stringUtil:StringUtil frameUtil:FrameUtil scaleFactorFactory:ScaleFactorFactory combatBaseBehaviorP:CombatBaseBehavior initIndexedAnimationInterfaceArrayP:IndexedAnimation[] indexedAnimationInterfaceArrayP:IndexedAnimation[] resetAnimationBehavior:ResetAnimationBehavior velocityInterface:VelocityProperties dimensionalBehavior:GDTwodBehavior gameLayerList:BasicArrayList gameLayerDestroyedList:BasicArrayList behaviorList:BasicArrayList rectangleArrayOfArrays:Rectangle[][] linkedGDGameLayerList:BasicArrayList tileSurfaces:int[] spriteMask:GDGameLayer bitmapText:GDBitmapText rectanglePath:GDRectanglePath strokeSurface:GDStrokeSurface abilities:GDAbilityBar viewControl:GDViewControl field:GDMarchingField fieldMask:GDMarchingField scrollView:GDScrollView buttonEffect:GDButtonEffect styledText:GDRichText pathOverlay:GDPathMotion emitters:GDParticleEmitter[] panelMargins:int[] worldImage:GDWorldImage[] recolorizer:GDRecolorizer skeleton:GDSkeletalSprite tiledScene:GDTiledScene grid:GDMutableGrid renderView:GDRenderView lightMap:GDLightMap selector:GDLevelSelector minimap:GDMinimap chatBubble:GDChatBubble titleMenu:GDTitleMenu upgradePicker:GDUpgradePicker gamepadTester:GDGamepadTester[] weaponHud:GDWeaponHud characterSelector:GDCharacterSelector questPanel:Panel gameOverDialog:GDGameOverDialog dialogueBox:GDDialogueBox transition:GDFlashTransition[] dialog:GDSettingsDialog shop:GDShopDialog floatingLabel:String gdObject:GDObject primitiveDrawing:Animation scalableProcessor:ScalableBaseProcessor moveProcessor:Processor processor:Processor velocityBehavior:VelocityBehaviorBase textChangeListener:TextChangeListener textEntryValue:String
section .data
g_GDGameLayer__sinit: dq 0
g_GDGameLayer__sv_HACK_ANIMATION_NAME: dq 0
section .text
f_GDGameLayer__sget_HACK_ANIMATION_NAME: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    push qword [g_GDGameLayer__sv_HACK_ANIMATION_NAME]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__sset_HACK_ANIMATION_NAME: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameLayer__sv_HACK_ANIMATION_NAME]
    push rax
    push qword [rbp+16]
    call f_jr_sset ; jsig II>I
    add rsp, 16
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDGameLayer__sv_NO_TILE_SURFACES: dq 0
section .text
f_GDGameLayer__sget_NO_TILE_SURFACES: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    push qword [g_GDGameLayer__sv_NO_TILE_SURFACES]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__sset_NO_TILE_SURFACES: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameLayer__sv_NO_TILE_SURFACES]
    push rax
    push qword [rbp+16]
    call f_jr_sset ; jsig II>I
    add rsp, 16
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDGameLayer__sv_NO_WORLD_IMAGE: dq 0
section .text
f_GDGameLayer__sget_NO_WORLD_IMAGE: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    push qword [g_GDGameLayer__sv_NO_WORLD_IMAGE]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__sset_NO_WORLD_IMAGE: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameLayer__sv_NO_WORLD_IMAGE]
    push rax
    push qword [rbp+16]
    call f_jr_sset ; jsig II>I
    add rsp, 16
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDGameLayer__sv_SHARED_FRAME_FACTORY: dq 0
section .text
f_GDGameLayer__sget_SHARED_FRAME_FACTORY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    push qword [g_GDGameLayer__sv_SHARED_FRAME_FACTORY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__sset_SHARED_FRAME_FACTORY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameLayer__sv_SHARED_FRAME_FACTORY]
    push rax
    push qword [rbp+16]
    call f_jr_sset ; jsig II>I
    add rsp, 16
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDGameLayer__sv_NO_EMITTERS: dq 0
section .text
f_GDGameLayer__sget_NO_EMITTERS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    push qword [g_GDGameLayer__sv_NO_EMITTERS]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__sset_NO_EMITTERS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameLayer__sv_NO_EMITTERS]
    push rax
    push qword [rbp+16]
    call f_jr_sset ; jsig II>I
    add rsp, 16
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDGameLayer__sv_MAX_ANDROID_SPRITE_EDGE: dq 0
section .text
f_GDGameLayer__sget_MAX_ANDROID_SPRITE_EDGE: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    mov rax, [g_GDGameLayer__sv_MAX_ANDROID_SPRITE_EDGE]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__sset_MAX_ANDROID_SPRITE_EDGE: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameLayer__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDGameLayer__sv_MAX_ANDROID_SPRITE_EDGE], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 49b5048afc7e59925e28 5 116 116 97 99 107
f_GDGameLayer__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_GDGameLayer__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameLayer__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_MultiPlayerGameLayer__clinit ; jsig >I
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    lea rax, [g_GDGameLayer__sv_HACK_ANIMATION_NAME]
    push rax
    lea rax, [jlso_49b5048afc7e59925e28]
    shr rax, 3
    push rax
    call f_jr_sset ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    lea rax, [g_GDGameLayer__sv_NO_TILE_SURFACES]
    push rax
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_sset ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    lea rax, [g_GDGameLayer__sv_NO_WORLD_IMAGE]
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_sset ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    lea rax, [g_GDGameLayer__sv_SHARED_FRAME_FACTORY]
    push rax
    push 1
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-16]
    push 0
    call f_NullRotationAnimationFactory__s_getFactoryInstance_0 ; jsig >I
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-16]
    push rax
    call f_jr_sset ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    lea rax, [g_GDGameLayer__sv_NO_EMITTERS]
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_sset ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    mov qword [g_GDGameLayer__sv_MAX_ANDROID_SPRITE_EDGE], 2048
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr d41d8cd98f00b204e980 0
f_GDGameLayer__initFields: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_StringUtil__s_getInstance_0 ; jsig >I
    push rax
    call f_GDGameLayer__uset_stringUtil ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_FrameUtil__s_getInstance_0 ; jsig >I
    push rax
    call f_GDGameLayer__uset_frameUtil ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+16]
    call f_ScaleFactorFactory__s_getInstance_0 ; jsig >I
    push rax
    call f_GDGameLayer__uset_scaleFactorFactory ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uget_scaleFactorFactory ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_DEFAULT_SCALE_FACTOR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameLayer__uset_SCALE_FACTOR ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uget_SCALE_FACTOR ; jsig I>I
    add rsp, 8
    imul rax, rax, 2
    movsxd rax, eax
    push rax
    call f_GDGameLayer__uset_SCALE_FACTOR2 ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_jm_getHalfWidth_0 ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jishr ; jsig II>I
    add rsp, 16
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_GDGameLayer__uset_quarterWidth ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_jm_getHalfHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jishr ; jsig II>I
    add rsp, 16
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_GDGameLayer__uset_quarterHeight ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp+16]
    call f_NullIndexedAnimationFactory__sget_NULL_INDEXED_ANIMATION_ARRAY ; jsig >I
    push rax
    call f_GDGameLayer__uset_indexedAnimationInterfaceArrayP ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDGameLayer__uset_linkedGDGameLayerList ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp+16]
    call f_GDGameLayer__sget_NO_TILE_SURFACES ; jsig >I
    push rax
    call f_GDGameLayer__uset_tileSurfaces ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uset_spriteMask ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp+16]
    call f_GDBitmapText__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_bitmapText ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+16]
    call f_GDRectanglePath__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_rectanglePath ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp+16]
    call f_GDStrokeSurface__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_strokeSurface ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
    push qword [rbp+16]
    call f_GDAbilityBar__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_abilities ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp+16]
    call f_GDViewControl__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_viewControl ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    push qword [rbp+16]
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_field ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp+16]
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_fieldMask ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp+16]
    call f_GDScrollView__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_scrollView ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    push qword [rbp+16]
    call f_GDButtonEffect__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_buttonEffect ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp+16]
    call f_GDRichText__sget_NONE ; jsig >I
    push rax
    call f_GDGameLayer__uset_styledText ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
    push qword [rbp+16]
    call f_GDPathMotion__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_pathOverlay ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
    push qword [rbp+16]
    call f_GDGameLayer__sget_NO_EMITTERS ; jsig >I
    push rax
    call f_GDGameLayer__uset_emitters ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp+16]
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameLayer__uset_panelMargins ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
    push qword [rbp+16]
    call f_GDGameLayer__sget_NO_WORLD_IMAGE ; jsig >I
    push rax
    call f_GDGameLayer__uset_worldImage ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
    push qword [rbp+16]
    call f_GDRecolorizer__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_recolorizer ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L26:
    push qword [rbp+16]
    call f_GDSkeletalSprite__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_skeleton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
    push qword [rbp+16]
    call f_GDTiledScene__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_tiledScene ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    push qword [rbp+16]
    call f_GDMutableGrid__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_grid ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
    push qword [rbp+16]
    call f_GDRenderView__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_renderView ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L30:
    push qword [rbp+16]
    call f_GDLightMap__sget_NONE ; jsig >I
    push rax
    call f_GDGameLayer__uset_lightMap ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
    push qword [rbp+16]
    call f_GDLevelSelector__sget_NONE ; jsig >I
    push rax
    call f_GDGameLayer__uset_selector ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp+16]
    call f_GDMinimap__sget_NONE ; jsig >I
    push rax
    call f_GDGameLayer__uset_minimap ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L33:
    push qword [rbp+16]
    call f_GDChatBubble__sget_NONE ; jsig >I
    push rax
    call f_GDGameLayer__uset_chatBubble ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L34:
    push qword [rbp+16]
    mov rax, 4607182418800017408 ; 1.0
    push rax
    call f_GDGameLayer__uset_viewZoom ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L35:
    push qword [rbp+16]
    call f_GDTitleMenu__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_titleMenu ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L36:
    push qword [rbp+16]
    call f_GDUpgradePicker__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_upgradePicker ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
    push qword [rbp+16]
    call f_GDGamepadTester__sget_NONE ; jsig >I
    push rax
    call f_GDGameLayer__uset_gamepadTester ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
    push qword [rbp+16]
    call f_GDWeaponHud__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_weaponHud ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
    push qword [rbp+16]
    call f_GDCharacterSelector__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_characterSelector ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L40:
    push qword [rbp+16]
    call f_Panel__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_questPanel ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L41:
    push qword [rbp+16]
    call f_GDGameOverDialog__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_gameOverDialog ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
    push qword [rbp+16]
    call f_GDDialogueBox__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_dialogueBox ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L43
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L43:
    push qword [rbp+16]
    call f_GDFlashTransition__sget_NONE ; jsig >I
    push rax
    call f_GDGameLayer__uset_transition ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L44
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L44:
    push qword [rbp+16]
    call f_GDSettingsDialog__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_dialog ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L45
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L45:
    push qword [rbp+16]
    call f_GDShopDialog__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_shop ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L46:
    push qword [rbp+16]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDGameLayer__uset_floatingLabel ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L47:
    push qword [rbp+16]
    push 1
    call f_GDGameLayer__uset_sceneLayerVisible ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L48
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L48:
    push qword [rbp+16]
    call f_ScalableBaseProcessor__s_getInstance_0 ; jsig >I
    push rax
    call f_GDGameLayer__uset_scalableProcessor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
    push qword [rbp+16]
    push qword [rbp+16]
    push qword [rbp+16]
    call f_MoveProcessor__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_GDGameLayer__uset_moveProcessor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L50
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L50:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uget_moveProcessor ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameLayer__uset_processor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L51:
    push qword [rbp+16]
    call f_DragVelocityBehavior__sget_instance ; jsig >I
    push rax
    call f_GDGameLayer__uset_velocityBehavior ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L52:
    push qword [rbp+16]
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDTextChangeListener__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_GDGameLayer__uset_textChangeListener ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L53
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L53:
    push qword [rbp+16]
    push -1
    call f_GDGameLayer__uset_timedAnimation ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L54
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L54:
    push qword [rbp+16]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDGameLayer__uset_textEntryValue ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L55
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L55:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_clipToSprite_3__pODD__xGDGameLayer_double_double: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    mov rax, [rbp-16]
    cmp rax, [rbp+40]
    jne .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+40]
    push qword [rbp-16]
    call f_GDGameLayer__uset_spriteMask ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jgetf_assignment__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameLayer__uset_maskAssignment ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-16]
    push 1
    call f_jsetf_maskSource__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jsetf_maskAnchorX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jsetf_maskAnchorY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_initPathDrawing_4__pZIII: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push 1
    call f_jm_initPathDrawing_5__hZIIIZ__xboolean_int_int_int_boolean ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_initPathDrawing_5__pZIIIZ: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+48]
    mov [rbp-16], rax
    mov rax, [rbp+40]
    mov [rbp-24], rax
    mov rax, [rbp+32]
    mov [rbp-32], rax
    mov rax, [rbp+24]
    mov [rbp-40], rax
    mov rax, [rbp+16]
    mov [rbp-48], rax
    call f_GDPrimitiveDrawing__new_0 ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-56]
    push qword [rbp-48]
    call f_jsetf_clearBetweenFrames__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-56]
    push qword [rbp-16]
    call f_jsetf_absolute__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-56]
    push 1
    push qword [rbp-24]
    call f_jm_color_2__hZI__xboolean_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-56]
    push 0
    push qword [rbp-32]
    call f_jm_color_2__hZI__xboolean_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp-56]
    push qword [rbp-40]
    call f_jsetf_outlineSize__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp+56]
    push qword [rbp-56]
    call f_GDGameLayer__uset_primitiveDrawing ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_initRectanglePath_7__pDDDDZSS: ; jsig IIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+64]
    mov [rbp-16], rax
    mov rax, [rbp+56]
    mov [rbp-24], rax
    mov rax, [rbp+48]
    mov [rbp-32], rax
    mov rax, [rbp+40]
    mov [rbp-40], rax
    mov rax, [rbp+32]
    mov [rbp-48], rax
    mov rax, [rbp+24]
    mov [rbp-56], rax
    mov rax, [rbp+16]
    mov [rbp-64], rax
    push qword [rbp+72]
    push qword [rbp+72]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_GDRectanglePath__new_8 ; jsig IIIIIIII>I
    add rsp, 64
    push rax
    call f_GDGameLayer__uset_rectanglePath ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__s_rectangleCoordinate_2__pOS: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call f_GDGameLayer__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L2
.L1:
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
.L2:
    push qword [rbp-16]
    push 0
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jgetf_rectanglePath__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_value_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_initAbilityBar_10__pSSIIIIIIZZ: ; jsig IIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 88
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+88]
    mov [rbp-16], rax
    mov rax, [rbp+80]
    mov [rbp-24], rax
    mov rax, [rbp+72]
    mov [rbp-32], rax
    mov rax, [rbp+64]
    mov [rbp-40], rax
    mov rax, [rbp+56]
    mov [rbp-48], rax
    mov rax, [rbp+48]
    mov [rbp-56], rax
    mov rax, [rbp+40]
    mov [rbp-64], rax
    mov rax, [rbp+32]
    mov [rbp-72], rax
    mov rax, [rbp+24]
    mov [rbp-80], rax
    mov rax, [rbp+16]
    mov [rbp-88], rax
    push qword [rbp+96]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp-88]
    call f_GDAbilityBar__new_10 ; jsig IIIIIIIIII>I
    add rsp, 80
    push rax
    call f_GDGameLayer__uset_abilities ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+96]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jm_updateSize_2__hII__xint_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+96]
    push qword [rbp-32]
    call f_jm_setWidth_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+96]
    push qword [rbp-40]
    call f_jm_setHeight_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_control_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_viewControl ; jsig I>I
    add rsp, 8
    push rax
    call f_GDViewControl__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDViewControl__new_0 ; jsig >I
    push rax
    call f_GDGameLayer__uset_viewControl ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_viewControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_initField_4__pIIII: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    call f_GDMarchingField__new_4 ; jsig IIII>I
    add rsp, 32
    push rax
    call f_GDGameLayer__uset_field ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_initResourceBar_2__pID: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    push qword [rbp-16]
    call f_GDGameLayer__uset_barMaximum ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_jm_setBarValue_1__hD__xdouble ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_barValue_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_barValue ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setBarValue_1__pD: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDGameLayer__uget_barMaximum ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDGameLayer__uset_barValue ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    call f_GDGameLayer__uget_barValue ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_setAnimationByIndex_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp+24]
    call f_jm_resetAnimation_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    jmp .L4
.L2:
    cmp qword [g_jexc], 0
    je .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_score_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_score ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr c77028ed7aef3949e9d3 1 64
f_GDGameLayer__m_setScore_1__pD: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDGameLayer__uset_score ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    call f_GDGameLayer__uget_bitmapText ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_c77028ed7aef3949e9d3]
    shr rax, 3
    push rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp-16]
    call f_jr_d2l ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L1
    jne .L1
    push qword [rbp-16]
    call f_jr_d2l ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    jmp .L2
.L1:
    push qword [rbp-16]
    call f_jr_strOfDouble ; jsig I>I
    add rsp, 8
.L2:
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_setText_1__hS__xString ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr d41d8cd98f00b204e980 0
; jstr 4c3b0c6d93f6d6417aa6 12 48 49 50 51 52 53 54 55 56 57 45 46
f_GDGameLayer__m_initScore_6__pSSIIID: ; jsig IIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+56]
    mov [rbp-16], rax
    mov rax, [rbp+48]
    mov [rbp-24], rax
    mov rax, [rbp+40]
    mov [rbp-32], rax
    mov rax, [rbp+32]
    mov [rbp-40], rax
    mov rax, [rbp+24]
    mov [rbp-48], rax
    mov rax, [rbp+16]
    mov [rbp-56], rax
    push qword [rbp+64]
    push qword [rbp-16]
    push qword [rbp-24]
    mov rax, 4607182418800017408 ; 1.0
    push rax
    push 0
    push 16777215
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_initBitmapText_6__hSSDIIS__xString_String_double_int_int_String ; jsig IIIIIII>I
    add rsp, 56
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+64]
    call f_GDGameLayer__uget_bitmapText ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_4c3b0c6d93f6d6417aa6]
    shr rax, 3
    push rax
    push qword [rbp-48]
    call f_jm_colorGlyphs_2__hSI__xString_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+64]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jm_updateSize_2__hII__xint_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+64]
    push qword [rbp-32]
    call f_jm_setWidth_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+64]
    push qword [rbp-40]
    call f_jm_setHeight_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+64]
    push qword [rbp-56]
    call f_jm_setScore_1__hD__xdouble ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_initScrollView_5__pSIIII: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+48]
    mov [rbp-16], rax
    mov rax, [rbp+40]
    mov [rbp-24], rax
    mov rax, [rbp+32]
    mov [rbp-32], rax
    mov rax, [rbp+24]
    mov [rbp-40], rax
    mov rax, [rbp+16]
    mov [rbp-48], rax
    push qword [rbp+56]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_GDScrollView__new_5 ; jsig IIIII>I
    add rsp, 40
    push rax
    call f_GDGameLayer__uset_scrollView ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+56]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_updateSize_2__hII__xint_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+56]
    push qword [rbp-24]
    call f_jm_setWidth_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+56]
    push qword [rbp-32]
    call f_jm_setHeight_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_textStyle_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_styledText ; jsig I>I
    add rsp, 8
    push rax
    call f_GDRichText__sget_NONE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDRichText__new_0 ; jsig >I
    push rax
    call f_GDGameLayer__uset_styledText ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_styledText ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setTextGeometry_2__pII: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_updateSize_2__hII__xint_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_setWidth_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+32]
    push qword [rbp-24]
    call f_jm_setHeight_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_initBitmapText_6__pSSDIIS: ; jsig IIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+56]
    mov [rbp-16], rax
    mov rax, [rbp+48]
    mov [rbp-24], rax
    mov rax, [rbp+40]
    mov [rbp-32], rax
    mov rax, [rbp+32]
    mov [rbp-40], rax
    mov rax, [rbp+24]
    mov [rbp-48], rax
    mov rax, [rbp+16]
    mov [rbp-56], rax
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDGameLayer__uget_bitmapText ; jsig I>I
    add rsp, 8
    push rax
    call f_GDBitmapText__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+64]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    call f_GDBitmapText__new_6 ; jsig IIIIII>I
    add rsp, 48
    push rax
    call f_GDGameLayer__uset_bitmapText ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_reflect_4__pOIII__xGDGameLayer_int_int_int: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+48]
    push 1
    call f_GDGameLayer__uset_mirrored ; jsig II>I
    add rsp, 16
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jsetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+48]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setPosition_3__hIII__xint_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push 255
    push qword [rbp-40]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp+48]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jgetf_initIndexedAnimationInterfaceArrayP__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_getFrame_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setFrame_1__hU ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    jmp .L9
.L6:
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
.L9:
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    push rax
    push qword [rbp-48]
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    movsx rax, ax
    push rax
    push qword [rbp+48]
    call f_jm_setAngle_2__hIO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp+48]
    push 0
    call f_jm_updateGDObject_1__hL__xlong ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_configureUnits_3__pIII: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDGameLayer__uget_unitWidth ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+40]
    push qword [rbp-16]
    call f_GDGameLayer__uset_unitWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDGameLayer__uset_fullWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_updateSize_2__hII__xint_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setUnits_1__pD: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameLayer__uget_unitWidth ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_fullWidth ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_unitWidth ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_updateSize_2__hII__xint_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_configurePanel_5__pIIIIZ: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+48]
    mov [rbp-16], rax
    mov rax, [rbp+40]
    mov [rbp-24], rax
    mov rax, [rbp+32]
    mov [rbp-32], rax
    mov rax, [rbp+24]
    mov [rbp-40], rax
    mov rax, [rbp+16]
    mov [rbp-48], rax
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDGameLayer__uget_panelMargins ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+56]
    push 4
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    mov rax, [rbp-16]
    mov rcx, [rbp-56]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    mov rax, [rbp-24]
    mov rcx, [rbp-56]
    mov rcx, [rcx*8+8]
    mov [rcx*8+8], rax
    mov rax, [rbp-32]
    mov rcx, [rbp-56]
    mov rcx, [rcx*8+8]
    mov [rcx*8+16], rax
    mov rax, [rbp-40]
    mov rcx, [rbp-56]
    mov rcx, [rcx*8+8]
    mov [rcx*8+24], rax
    mov rax, [rbp-56]
    push rax
    call f_GDGameLayer__uset_panelMargins ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+56]
    push qword [rbp-48]
    call f_GDGameLayer__uset_panelTiled ; jsig II>I
    add rsp, 16
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_initGrid_7__pSSIIISS: ; jsig IIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 72
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+64]
    mov [rbp-16], rax
    mov rax, [rbp+56]
    mov [rbp-24], rax
    mov rax, [rbp+48]
    mov [rbp-32], rax
    mov rax, [rbp+40]
    mov [rbp-40], rax
    mov rax, [rbp+32]
    mov [rbp-48], rax
    mov rax, [rbp+24]
    mov [rbp-56], rax
    mov rax, [rbp+16]
    mov [rbp-64], rax
    push qword [rbp+72]
    push 1
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    push 0
    push qword [rbp-16]
    call f_GDWorldImage__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-72]
    push rax
    call f_GDGameLayer__uset_worldImage ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+72]
    push qword [rbp+72]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_GDMutableGrid__new_7 ; jsig IIIIIII>I
    add rsp, 56
    push rax
    call f_GDGameLayer__uset_grid ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_initTiledScene_6__pSSSIDD: ; jsig IIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+56]
    mov [rbp-16], rax
    mov rax, [rbp+48]
    mov [rbp-24], rax
    mov rax, [rbp+40]
    mov [rbp-32], rax
    mov rax, [rbp+32]
    mov [rbp-40], rax
    mov rax, [rbp+24]
    mov [rbp-48], rax
    mov rax, [rbp+16]
    mov [rbp-56], rax
    push qword [rbp+64]
    push 1
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    push 0
    push qword [rbp-16]
    call f_GDWorldImage__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-64]
    push rax
    call f_GDGameLayer__uset_worldImage ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+64]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    call f_GDTiledScene__new_5 ; jsig IIIII>I
    add rsp, 40
    push rax
    call f_GDGameLayer__uset_tiledScene ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_pathBox_4__pIIII: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_pathOriginX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDGameLayer__uset_pathLeft ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+48]
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_pathOriginY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDGameLayer__uset_pathTop ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_pathOriginX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDGameLayer__uset_pathRight ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+48]
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_pathOriginY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDGameLayer__uset_pathBottom ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+48]
    push 1
    call f_GDGameLayer__uset_hasPathBox ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_hasPathBox_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_hasPathBox ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L1
    mov eax, 1
    jmp .L2
.L1:
    xor eax, eax
.L2:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_pathContact_1__pO__xGDGameLayer: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push qword [rbp+24]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_pathRight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_pathLeft__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L1
    push qword [rbp-16]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_pathRight__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_pathLeft ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L1
    push qword [rbp+24]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_pathBottom ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_pathTop__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L1
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_pathBottom__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_pathTop ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L1
    mov eax, 1
    jmp .L2
.L1:
    xor eax, eax
.L2:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_hasPathOrigin_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_pathFrame ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDGameLayer__uget_pathOriginX ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L3
    jne .L3
    push qword [rbp+16]
    call f_GDGameLayer__uget_pathOriginY ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L4
    je .L1
.L4:
.L3:
    mov eax, 1
    jmp .L2
.L1:
    xor eax, eax
.L2:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_spriteOriginX_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_pathOriginX ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_spriteOriginY_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_pathOriginY ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_pathContains_2__pII: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+32]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_pathOriginX ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_pathOriginY ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L5
    mov rax, [rbp-48]
    push rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L5
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L5
    mov rax, [rbp-56]
    push rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L5
    mov eax, 1
    jmp .L6
.L5:
    xor eax, eax
.L6:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_pathFrame_3__pADD__xGDWorldImageA_double_double: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    push 0
    call f_GDGameLayer__uset_hasPathBox ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-16]
    call f_GDGameLayer__uset_worldImage ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push 1
    call f_GDGameLayer__uset_pathFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDGameLayer__uset_pathOriginX ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDGameLayer__uset_pathOriginY ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setSliderAngle_1__pI: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDCameraProjection__s_getInstance_0 ; jsig >I
    push rax
    call f_jm_supportsSliderRotation_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    mov rax, [rbp-16]
    jmp .L2
.L1:
    xor eax, eax
.L2:
    push rax
    call f_GDGameLayer__uset_sliderAngle ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_sliderCoordinate_3__pIIZ: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 72
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDGameLayer__uget_sliderAngle ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    cmp qword [rbp-32], 0
    jz .L2
    mov rax, [rbp-16]
    jmp .L3
.L2:
    mov rax, [rbp-24]
.L3:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+40]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_jm_getX2_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+40]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+40]
    call f_GDGameLayer__uget_sliderAngle ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    mov rax, [rbp-16]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-64], rax
    mov rax, [rbp-24]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-72], rax
    push qword [rbp-8]
    cmp qword [rbp-32], 0
    jz .L7
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-64]
    push rax
    push qword [rbp-56]
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-72]
    push rax
    push qword [rbp-56]
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    jmp .L8
.L7:
    mov rax, [rbp-48]
    push rax
    mov rax, [rbp-64]
    push rax
    push qword [rbp-56]
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-72]
    push rax
    push qword [rbp-56]
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
.L8:
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_initSelector_5__pSIIZA__xString_int_int_boolean_intA: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+48]
    mov [rbp-16], rax
    mov rax, [rbp+40]
    mov [rbp-24], rax
    mov rax, [rbp+32]
    mov [rbp-32], rax
    mov rax, [rbp+24]
    mov [rbp-40], rax
    mov rax, [rbp+16]
    mov [rbp-48], rax
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDGameLayer__uget_selector ; jsig I>I
    add rsp, 8
    push rax
    call f_GDLevelSelector__sget_NONE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+56]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_GDLevelSelector__new_5 ; jsig IIIII>I
    add rsp, 40
    push rax
    call f_GDGameLayer__uset_selector ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_beginMap_13__pZZZDDDDDDDIIL: ; jsig IIIIIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 112
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+112]
    mov [rbp-16], rax
    mov rax, [rbp+104]
    mov [rbp-24], rax
    mov rax, [rbp+96]
    mov [rbp-32], rax
    mov rax, [rbp+88]
    mov [rbp-40], rax
    mov rax, [rbp+80]
    mov [rbp-48], rax
    mov rax, [rbp+72]
    mov [rbp-56], rax
    mov rax, [rbp+64]
    mov [rbp-64], rax
    mov rax, [rbp+56]
    mov [rbp-72], rax
    mov rax, [rbp+48]
    mov [rbp-80], rax
    mov rax, [rbp+40]
    mov [rbp-88], rax
    mov rax, [rbp+32]
    mov [rbp-96], rax
    mov rax, [rbp+24]
    mov [rbp-104], rax
    mov rax, [rbp+16]
    mov [rbp-112], rax
    push qword [rbp-8]
    push qword [rbp+120]
    call f_GDGameLayer__uget_minimap ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMinimap__sget_NONE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+120]
    call f_GDMinimap__new_0 ; jsig >I
    push rax
    call f_GDGameLayer__uset_minimap ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp+120]
    call f_GDGameLayer__uget_minimap ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+120]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp-88]
    push qword [rbp-96]
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jm_begin_14__hOZZZDDDDDDDIIL ; jsig IIIIIIIIIIIIIII>I
    add rsp, 120
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_configureCharacterSelector_3__pAAA__xStringA_intA_StringAA: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_updateSize_2__hII__xint_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+40]
    call f_jm_updateSize_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_GDCharacterSelector__new_3 ; jsig III>I
    add rsp, 24
    push rax
    call f_GDGameLayer__uset_characterSelector ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_configureWeaponHud_3__pIIZ: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jsetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+40]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jsetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_GDWeaponHud__new_3 ; jsig III>I
    add rsp, 24
    push rax
    call f_GDGameLayer__uset_weaponHud ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_configureUpgradePicker_8__pSSSIIZZZ: ; jsig IIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 72
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+72]
    mov [rbp-16], rax
    mov rax, [rbp+64]
    mov [rbp-24], rax
    mov rax, [rbp+56]
    mov [rbp-32], rax
    mov rax, [rbp+48]
    mov [rbp-40], rax
    mov rax, [rbp+40]
    mov [rbp-48], rax
    mov rax, [rbp+32]
    mov [rbp-56], rax
    mov rax, [rbp+24]
    mov [rbp-64], rax
    mov rax, [rbp+16]
    mov [rbp-72], rax
    push qword [rbp+80]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-72]
    call f_GDUpgradePicker__new_8 ; jsig IIIIIIII>I
    add rsp, 64
    push rax
    call f_GDGameLayer__uset_upgradePicker ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_configureCenteredText_2__pII: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    push 1
    call f_GDGameLayer__uset_centeredTextBox ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jsetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+32]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jsetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+32]
    call f_jm_updateSize_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_hitTop_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_centeredTextBox ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    jmp .L2
.L1:
    xor eax, eax
.L2:
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_hitBottom_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_centeredTextBox ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    jmp .L2
.L1:
    xor eax, eax
.L2:
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_configureTextBackdrop_1__pS: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_GDCameraProjection__s_getInstance_0 ; jsig >I
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_textBackdrop_2__hOS ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__init_16: ; jsig IIIIIIIIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 248
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+136]
    mov [rbp-16], rax
    mov rax, [rbp+128]
    mov [rbp-24], rax
    mov rax, [rbp+120]
    mov [rbp-32], rax
    mov rax, [rbp+112]
    mov [rbp-40], rax
    mov rax, [rbp+104]
    mov [rbp-48], rax
    mov rax, [rbp+96]
    mov [rbp-56], rax
    mov rax, [rbp+88]
    mov [rbp-64], rax
    mov rax, [rbp+80]
    mov [rbp-72], rax
    mov rax, [rbp+72]
    mov [rbp-80], rax
    mov rax, [rbp+64]
    mov [rbp-88], rax
    mov rax, [rbp+56]
    mov [rbp-96], rax
    mov rax, [rbp+48]
    mov [rbp-104], rax
    mov rax, [rbp+40]
    mov [rbp-112], rax
    mov rax, [rbp+32]
    mov [rbp-120], rax
    mov rax, [rbp+24]
    mov [rbp-128], rax
    mov rax, [rbp+16]
    mov [rbp-136], rax
    push qword [rbp+144]
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-96]
    push qword [rbp-112]
    call f_MultiPlayerGameLayer__init_5 ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+144]
    call f_GDGameLayer__initFields ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+144]
    push qword [rbp-16]
    call f_GDGameLayer__uset_primitiveDrawing ; jsig II>I
    add rsp, 16
    push qword [rbp+144]
    push qword [rbp-24]
    call f_GDGameLayer__uset_gameLayerList ; jsig II>I
    add rsp, 16
    push qword [rbp+144]
    push qword [rbp-32]
    call f_GDGameLayer__uset_gameLayerDestroyedList ; jsig II>I
    add rsp, 16
    push qword [rbp+144]
    push qword [rbp-40]
    call f_GDGameLayer__uset_behaviorList ; jsig II>I
    add rsp, 16
    push qword [rbp+144]
    push qword [rbp-120]
    call f_GDGameLayer__uset_gdObject ; jsig II>I
    add rsp, 16
    push qword [rbp+144]
    push 0
    call f_GDGameLayer__uset_animationPaused ; jsig II>I
    add rsp, 16
    push qword [rbp+144]
    push 0
    call f_GDGameLayer__uset_projectWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+144]
    push qword [rbp-48]
    call f_GDGameLayer__uset_velocityInterface ; jsig II>I
    add rsp, 16
    push qword [rbp+144]
    push qword [rbp+144]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+144]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+144]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_initPositionXYZ_3__hIII ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+144]
    call f_jm_initPosition_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+144]
    push qword [rbp-120]
    call f_jgetf_sharedFrame__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameLayer__uset_worldImage ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+144]
    call f_GDGameLayer__uget_worldImage ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L6
    mov rax, [rbp-80]
    jmp .L7
.L6:
    call f_GDGameLayer__sget_SHARED_FRAME_FACTORY ; jsig >I
.L7:
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-144]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    call f_GDCameraProjection__s_getInstance_0 ; jsig >I
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    call f_AndroidUtil__s_isAndroid_0 ; jsig >I
    test rax, rax
    jz .L11
    call f_GDGameLayer__sget_MAX_ANDROID_SPRITE_EDGE ; jsig >I
    jmp .L12
.L11:
    call f_Integer__sget_MAX_VALUE ; jsig >I
.L12:
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp+144]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_NullGraphics__sget_NULL_GRAPHICS ; jsig >I
    push rax
    call f_jm_Width_1__hU ; jsig II>I
    add rsp, 16
    mov [rbp-176], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
    push qword [rbp+144]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_NullGraphics__sget_NULL_GRAPHICS ; jsig >I
    push rax
    call f_jm_Height_1__hU ; jsig II>I
    add rsp, 16
    mov [rbp-184], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp-176]
    push qword [rbp-184]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-192], rax
    cmp rax, [rbp-168]
    jle .L16
    cmp qword [rbp-176], 0
    jle .L16
    cmp qword [rbp-184], 0
    jle .L16
    push qword [rbp+144]
    push 1
    mov rax, [rbp-176]
    imul rax, [rbp-168]
    push rax
    push qword [rbp-192]
    call f_jldiv ; jsig II>I
    add rsp, 16
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDGameLayer__uset_spriteRasterWidth ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp+144]
    push 1
    mov rax, [rbp-184]
    imul rax, [rbp-168]
    push rax
    push qword [rbp-192]
    call f_jldiv ; jsig II>I
    add rsp, 16
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDGameLayer__uset_spriteRasterHeight ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    jmp .L19
.L16:
    push qword [rbp+144]
    push 0
    call f_GDGameLayer__uset_spriteRasterWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+144]
    push 0
    call f_GDGameLayer__uset_spriteRasterHeight ; jsig II>I
    add rsp, 16
.L19:
    call f_jr_lmark ; jsig >I
    mov [rbp-200], rax
    xor eax, eax
    mov [rbp-208], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-216], rax
    mov rax, 1
    mov [rbp-224], rax
.L20:
    push qword [rbp-216]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-224], 0
    jnz .L22
    mov rax, [rbp-208]
    add rax, 1
    movsxd rax, eax
    mov [rbp-208], rax
.L22:
    mov qword [rbp-224], 0
    mov rax, [rbp-208]
    cmp rax, [rbp-152]
    jl .L23
    jmp .L21
.L23:
    call f_jr_lmark ; jsig >I
    mov [rbp-232], rax
    push qword [rbp+144]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-208]
    call f_jm_getAnimationFromIndex_1__hI__xint ; jsig II>I
    add rsp, 16
    mov [rbp-240], rax
    push qword [rbp-240]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
    call f_ScaleProperties__new_0 ; jsig >I
    mov [rbp-248], rax
    push qword [rbp-248]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
    push qword [rbp-248]
    push qword [rbp+144]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_initScaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+144]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_scaleX ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L26:
    push qword [rbp-248]
    push qword [rbp+144]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_initScaleY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+144]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_scaleY ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
    push qword [rbp-248]
    push qword [rbp+144]
    call f_GDGameLayer__uget_spriteRasterWidth ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L28
    push qword [rbp+144]
    call f_GDGameLayer__uget_spriteRasterWidth ; jsig I>I
    add rsp, 8
    jmp .L29
.L28:
    mov rax, [rbp-176]
.L29:
    push rax
    call f_jsetf_scaleWidth ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L30:
    push qword [rbp-248]
    push qword [rbp+144]
    call f_GDGameLayer__uget_spriteRasterHeight ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L31
    push qword [rbp+144]
    call f_GDGameLayer__uget_spriteRasterHeight ; jsig I>I
    add rsp, 8
    jmp .L32
.L31:
    mov rax, [rbp-184]
.L32:
    push rax
    call f_jsetf_scaleHeight ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L33:
    push qword [rbp-8]
    push qword [rbp+144]
    call f_GDGameLayer__uget_spriteRasterWidth ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L35
    mov rax, [rbp-240]
    push rax
    call f_StringUtil__s_getInstance_0 ; jsig >I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L35
    push qword [rbp-240]
    call f_GDGameLayer__sget_HACK_ANIMATION_NAME ; jsig >I
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jl .L35
    mov eax, 1
    jmp .L36
.L35:
    xor eax, eax
.L36:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp-248]
    push 1
    call f_jsetf_shouldScale ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
    jmp .L38
.L34:
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
.L38:
    push qword [rbp-8]
    push qword [rbp-144]
    push qword [rbp-208]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_CustomTextBoxIndexedAnimationFactory
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L40
    push qword [rbp-144]
    push qword [rbp-208]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-248]
    call f_jm_setInitialScale_1__hO__xScaleProperties ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L41:
    jmp .L42
.L40:
    cmp qword [g_jexc], 0
    je .L43
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L43:
.L42:
    push qword [rbp-232]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L20
.L21:
    push qword [rbp-200]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp+144]
    push qword [rbp-128]
    push qword [rbp+144]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jm_init_2__hOA ; jsig III>I
    add rsp, 24
    push rax
    call f_GDGameLayer__uset_initIndexedAnimationInterfaceArrayP ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L44
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L44:
    call f_jr_lmark ; jsig >I
    mov [rbp-200], rax
    push qword [rbp+144]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-208], rax
    push qword [rbp-208]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L45
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L45:
    xor eax, eax
    mov [rbp-216], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-224], rax
.L46:
    push qword [rbp-224]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-216]
    push rax
    push qword [rbp-208]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L48
    jmp .L47
.L48:
    push qword [rbp-208]
    push qword [rbp-216]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-232], rax
    push qword [rbp-232]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
    inc qword [rbp-216]
    push qword [rbp-160]
    push qword [rbp-232]
    call f_jm_prepareSprite_1__hO__xIndexedAnimation ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L50
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L50:
    jmp .L46
.L47:
    push qword [rbp-200]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L51:
    push qword [rbp+144]
    push qword [rbp+144]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setIndexedAnimationInterfaceArray_1__hA ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L52:
    push qword [rbp-8]
    push qword [rbp+144]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_getSize_0 ; jsig I>I
    add rsp, 8
    cmp rax, 90
    jl .L54
    cmp qword [rbp-136], 0
    jz .L54
    mov eax, 1
    jmp .L55
.L54:
    xor eax, eax
.L55:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L53
    push qword [rbp+144]
    call f_ResetRotationAnimationBehavior__s_getInstance_0 ; jsig >I
    push rax
    call f_GDGameLayer__uset_resetAnimationBehavior ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L56
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L56:
    jmp .L57
.L53:
    cmp qword [g_jexc], 0
    je .L58
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L59
.L58:
    push qword [rbp+144]
    call f_ResetAnimationBehavior__s_getInstance_0 ; jsig >I
    push rax
    call f_GDGameLayer__uset_resetAnimationBehavior ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L60
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L60:
.L59:
.L57:
    push qword [rbp-128]
    push qword [rbp+144]
    call f_jm_add_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L61
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L61:
    xor eax, eax
    mov [rbp-200], rax
    push qword [rbp-200]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-208], rax
    push qword [rbp-8]
    push qword [rbp+144]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L63
    push qword [rbp+144]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_isThreed_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L63
    mov eax, 1
    jmp .L64
.L63:
    xor eax, eax
.L64:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L62
    push qword [rbp-208]
    lea rax, [rbp-200]
    push rax
    push qword [rbp-128]
    push qword [rbp+144]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I>I
    add rsp, 8
    push rax
    call f_GDThreedBehavior__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L65
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L65:
    jmp .L66
.L62:
    cmp qword [g_jexc], 0
    je .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L68
.L67:
    push qword [rbp-208]
    lea rax, [rbp-200]
    push rax
    push qword [rbp-128]
    call f_GDTwodBehavior__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L69
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L69:
.L68:
.L66:
    push qword [rbp+144]
    push qword [rbp-200]
    call f_GDGameLayer__uset_dimensionalBehavior ; jsig II>I
    add rsp, 16
    push qword [rbp+144]
    call f_DamageableBaseBehavior__s_getInstance_0 ; jsig >I
    push rax
    push qword [rbp+144]
    call f_GDDestroyableSimpleBehavior__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_CombatBaseBehavior__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_GDGameLayer__uset_combatBaseBehaviorP ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L70
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L70:
    push qword [rbp+144]
    call f_GDGameLayer__uget_dimensionalBehavior ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+144]
    push qword [rbp-120]
    call f_jm_reset_2__hOO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L71
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L71:
    push qword [rbp+144]
    push qword [rbp-104]
    call f_GDGameLayer__uset_rectangleArrayOfArrays ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__new_16: ; jsig IIIIIIIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameLayer__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDGameLayer
    push jsize_GDGameLayer
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+136]
    push qword [rbp+128]
    push qword [rbp+120]
    push qword [rbp+112]
    push qword [rbp+104]
    push qword [rbp+96]
    push qword [rbp+88]
    push qword [rbp+80]
    push qword [rbp+72]
    push qword [rbp+64]
    push qword [rbp+56]
    push qword [rbp+48]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDGameLayer__init_16 ; jsig IIIIIIIIIIIIIIIII>I
    add rsp, 136
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_hasCollisionMask_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_rectangleArrayOfArrays ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L2
    push qword [rbp+16]
    call f_GDGameLayer__uget_rectangleArrayOfArrays ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L2
    push qword [rbp+16]
    call f_GDGameLayer__uget_rectangleArrayOfArrays ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L2
    mov eax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L4
.L1:
    cmp qword [g_jexc], 0
    je .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L5:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setGDObject_1__pO__xGDObject: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameLayer__uget_assignment ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDGameLayer__uset_assignment ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    call f_GDGamepadTester__sget_NONE ; jsig >I
    push rax
    call f_GDGameLayer__uset_gamepadTester ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+24]
    call f_GDStrokeSurface__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_strokeSurface ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameLayer__uget_skeleton ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSkeletalSprite__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp+24]
    call f_GDSkeletalSprite__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_skeleton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+24]
    call f_GDGameLayer__sget_NO_WORLD_IMAGE ; jsig >I
    push rax
    call f_GDGameLayer__uset_worldImage ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    jmp .L6
.L3:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
.L6:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameLayer__uset_spriteMask ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 0
    call f_GDGameLayer__uset_maskSource ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    xor eax, eax
    mov [rbp-32], rax
    mov rax, 1
    mov [rbp-40], rax
.L9:
    cmp qword [rbp-40], 0
    jnz .L11
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
.L11:
    mov qword [rbp-40], 0
    mov rax, [rbp-32]
    cmp rax, [rbp-24]
    jl .L12
    jmp .L10
.L12:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_resetFrameTime_1__hO__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_frameUtil ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    movsx rax, ax
    push rax
    push 1
    call f_jm_getFrameForAngle_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setFrame_1__hU ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
    jmp .L9
.L10:
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_angleP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_angleP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp+24]
    call f_GDGameLayer__uget_dimensionalBehavior ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setAnimationArray_1__hA ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setIndexedAnimationInterfaceArray_1__hA ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp+24]
    call f_GDGameLayer__uget_dimensionalBehavior ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_reset_2__hOO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDGameLayer__uset_gdObject ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 0
    call f_GDGameLayer__uset_animationPaused ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 0
    call f_GDGameLayer__uset_projectWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    call f_GDRecolorizer__sget_EMPTY ; jsig >I
    push rax
    call f_GDGameLayer__uset_recolorizer ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    push qword [rbp+24]
    push 0
    call f_GDGameLayer__uset_mirrored ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    call f_GDGameLayer__sget_NO_EMITTERS ; jsig >I
    push rax
    call f_GDGameLayer__uset_emitters ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_initPositionXYZ_3__hIII ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
    push qword [rbp+24]
    call f_jm_initPosition_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
    push qword [rbp+24]
    push 0
    call f_jm_setDestroyed_1__hZ__xboolean ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_set_1__pO__xGL: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    xor eax, eax
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L2:
    cmp qword [rbp-56], 0
    jnz .L4
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L4:
    mov qword [rbp-56], 0
    mov rax, [rbp-48]
    cmp rax, [rbp-24]
    jl .L5
    jmp .L3
.L5:
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_OpenGLSurfaceChangedInterface ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-32]
    push qword [rbp-16]
    call f_jm_set_1__hO__xGL ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    jmp .L2
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_getVelocityProperties_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_velocityInterface ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setRotation_1__pI: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_dimensionalBehavior ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_setRotation_2__hOI ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_getInitIndexedAnimationInterfaceArray_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setIndexedAnimationInterfaceArray_1__pA__xIndexedAnimationA: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDGameLayer__uset_indexedAnimationInterfaceArrayP ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_getIndexedAnimationInterfaceArray_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_indexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_getIndexedAnimationInterface_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_indexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_getCombatBaseBehavior_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_combatBaseBehaviorP ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_damage_2__pII: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_combatBaseBehaviorP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getDamageableBaseBehavior_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_damage_2__hII ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_getDamage_1__pI: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameLayer__uget_combatBaseBehaviorP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getDamageableBaseBehavior_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getDamage_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_isDestroyed_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_combatBaseBehaviorP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getDestroyableBaseBehavior_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setDestroyed_1__pZ: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_gameLayerList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_jm_remove_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+24]
    call f_GDGameLayer__uget_gameLayerDestroyedList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_jm_add_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+24]
    call f_GDGameLayer__uget_combatBaseBehaviorP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getDestroyableBaseBehavior_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_setDestroyed_1__hZ ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_move_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_velocityInterface ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getVelocityXBasicDecimalP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getUnscaled_0 ; jsig I>I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_GDGameLayer__uget_velocityInterface ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getVelocityYBasicDecimalP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getUnscaled_0 ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uget_realX ; jsig I>I
    add rsp, 8
    add rax, [rbp-16]
    push rax
    call f_GDGameLayer__uset_realX ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uget_realY ; jsig I>I
    add rsp, 8
    add rax, [rbp-24]
    push rax
    call f_GDGameLayer__uset_realY ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    call f_GDGameLayer__uget_scaleFactorFactory ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_DEFAULT_SCALE_VALUE ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+16]
    call f_GDGameLayer__uget_realX ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jldiv ; jsig II>I
    add rsp, 16
    movsxd rax, eax
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+16]
    call f_GDGameLayer__uget_realY ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jldiv ; jsig II>I
    add rsp, 16
    movsxd rax, eax
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+16]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp+16]
    call f_GDGameLayer__uget_z ; jsig I>I
    add rsp, 8
    push rax
    call f_MultiPlayerGameLayer__m_setPosition_3__hIIU ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_isMovingX_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_velocityInterface ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getVelocityXBasicDecimalP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getScaled_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_SCALE_FACTOR ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    movsxd rax, eax
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_isMovingY_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_velocityInterface ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getVelocityYBasicDecimalP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getScaled_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_SCALE_FACTOR ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    movsxd rax, eax
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setPosition_3__pIII: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_MultiPlayerGameLayer__m_setPosition_3__hIII ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    call f_ScaleFactorFactory__s_getInstance_0 ; jsig >I
    push rax
    call f_jgetf_DEFAULT_SCALE_VALUE ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+40]
    mov rax, [rbp-16]
    imul rax, [rbp-40]
    movsxd rax, eax
    push rax
    call f_GDGameLayer__uset_realX ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    mov rax, [rbp-24]
    imul rax, [rbp-40]
    movsxd rax, eax
    push rax
    call f_GDGameLayer__uset_realY ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_AddForceUsingPolarCoordinates_3__pDDD__xdouble_double_double: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    mov rax, [rbp-16]
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, [rbp-24]
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, [rbp-32]
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jm_AddForceUsingPolarCoordinates_3__hDDD__xfloat_float_float ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_AddForceUsingPolarCoordinates_3__pDDD__xfloat_float_float: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-16]
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    movsx rax, ax
    mov [rbp-40], rax
.L1:
    cmp qword [rbp-40], 359
    jg .L3
    jmp .L2
.L3:
    mov rax, [rbp-40]
    sub rax, 360
    movsxd rax, eax
    movsx rax, ax
    mov [rbp-40], rax
    jmp .L1
.L2:
.L4:
    cmp qword [rbp-40], 0
    jl .L6
    jmp .L5
.L6:
    mov rax, [rbp-40]
    add rax, 360
    movsxd rax, eax
    movsx rax, ax
    mov [rbp-40], rax
    jmp .L4
.L5:
    push qword [rbp+40]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jsetf_forceAngle__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp+40]
    call f_GDGameLayer__uget_velocityInterface ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jr_d2l ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGameLayer__uget_SCALE_FACTOR2 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    push rax
    push qword [rbp-40]
    push 0
    call f_jm_setVelocityi_3__hLII ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L9
    jne .L9
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDGameLayer__uget_processor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGameLayer__uget_moveProcessor ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp+40]
    push qword [rbp+40]
    push qword [rbp+40]
    call f_MoveAndUpdateProcessor__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_GDGameLayer__uset_processor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
.L10:
.L9:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_linearVelocityAngle_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_jm_getVelocityProperties_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getVelocityXBasicDecimalP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getUnscaled_0 ; jsig I>I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_jm_getVelocityProperties_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getVelocityYBasicDecimalP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getUnscaled_0 ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    mov rax, [rbp-24]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-16]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_atan2_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_StopForce_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_velocityInterface ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push 0
    push 0
    call f_jm_setVelocityi_3__hIII ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_AddForce_2__pDD: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    push qword [rbp-16]
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jm_AddForce_2__hII__xint_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_AddForce_2__pII: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_velocityInterface ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getVelocityXBasicDecimalP_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_SCALE_FACTOR2 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_setint_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+32]
    call f_GDGameLayer__uget_velocityInterface ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getVelocityYBasicDecimalP_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_SCALE_FACTOR2 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_setint_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_rememberPlacement_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameLayer__uset_placementX ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameLayer__uset_placementY ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+16]
    push 1
    call f_GDGameLayer__uset_hasPlacement ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr d41d8cd98f00b204e980 0
f_GDGameLayer__m_restorePlacement_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_titleMenu ; jsig I>I
    add rsp, 8
    push rax
    call f_GDTitleMenu__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDGameLayer__uget_titleMenu ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_reset_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_upgradePicker ; jsig I>I
    add rsp, 8
    push rax
    call f_GDUpgradePicker__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp+16]
    call f_GDGameLayer__uget_upgradePicker ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    jmp .L7
.L5:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
.L7:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_characterSelector ; jsig I>I
    add rsp, 8
    push rax
    call f_GDCharacterSelector__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp+16]
    call f_GDGameLayer__uget_characterSelector ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    jmp .L11
.L9:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
.L11:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_gameOverDialog ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameOverDialog__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp+16]
    call f_GDGameLayer__uget_gameOverDialog ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
    jmp .L15
.L13:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
.L15:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_dialogueBox ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp+16]
    call f_GDGameLayer__uget_dialogueBox ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    jmp .L19
.L17:
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
.L19:
    push qword [rbp+16]
    call f_GDFlashTransition__sget_NONE ; jsig >I
    push rax
    call f_GDGameLayer__uset_transition ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
    push qword [rbp+16]
    push 0
    call f_GDGameLayer__uset_textEntryActive ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDGameLayer__uset_textEntryValue ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_dialog ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp+16]
    call f_GDGameLayer__uget_dialog ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_reset_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    jmp .L24
.L22:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
.L24:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_shop ; jsig I>I
    add rsp, 8
    push rax
    call f_GDShopDialog__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp+16]
    call f_GDGameLayer__uget_shop ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_reset_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
    jmp .L28
.L26:
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
.L28:
    push qword [rbp+16]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDGameLayer__uset_floatingLabel ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_hasPlacement ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L30
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_placementX ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setX_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_placementY ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setY_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp+16]
    call f_jm_updatePosition_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L33:
.L30:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_updatePosition_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setPosition_3__hIII__xint_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_updateSize_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setWidth_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setHeight_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_process_1__pL: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_processor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_processt_1__hL__xlong ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_updateGDObject_1__pL: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_x ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setX_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_y ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setY_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_updateRotation_1__hL__xlong ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    cmp qword [rbp-24], 0
    jge .L5
    mov qword [rbp-24], 0
.L5:
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    xor eax, eax
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
.L7:
    cmp qword [rbp-48], 0
    jnz .L9
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L9:
    mov qword [rbp-48], 0
    mov rax, [rbp-40]
    cmp rax, [rbp-32]
    jl .L10
    jmp .L8
.L10:
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jm_setAlpha_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp+24]
    call f_GDGameLayer__uget_scalableProcessor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_process_2__hOO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_basicColor__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_BasicColorFactory__s_getInstance_0 ; jsig >I
    push rax
    call f_jgetf_NULL_COLOR ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_basicColor__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_changeBasicColor_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
    jmp .L15
.L13:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
.L15:
    jmp .L7
.L8:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_hasAnimationEnded_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_GDIndividualAnimationBehavior__s_hasAnimationEnded_1__hO__xIndexedAnimation ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_resetFrameTime_1__pO__xIndexedAnimation: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_getAnimationBehavior_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_IndexedAnimationBehavior
    call f_jisa ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp-16]
    call f_jm_getAnimationBehavior_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jcast_IndexedAnimationBehavior ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-32]
    push 0
    call f_jsetf_elapsedTime ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L4
.L1:
    cmp qword [g_jexc], 0
    je .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_pauseAnimation_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_jm_getIndexedAnimationInterface_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getFrame_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameLayer__uset_pausedFrame ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    push 1
    call f_GDGameLayer__uset_animationPaused ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_changeFrame_1__pI: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_jm_getIndexedAnimationInterface_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_setFrame_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDGameLayer__uset_pausedFrame ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_advanceSingleFrame_2__pLI: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDGameLayer__uget_timedAnimation ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameLayer__uset_timedAnimation ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+32]
    push 0
    call f_GDGameLayer__uset_singleFrameElapsed ; jsig II>I
    add rsp, 16
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDGameLayer__uset_singleFrameDuration ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDGameLayer__uget_animationPaused ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L6
    cmp qword [rbp-24], 0
    jl .L6
    push qword [rbp+32]
    call f_GDGameLayer__uget_singleFrameElapsed ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
    jge .L6
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDGameLayer__uget_singleFrameElapsed ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+32]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_timeScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    push rax
    call f_GDGameLayer__uset_singleFrameElapsed ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
.L5:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_singleFrameEnded_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_timedAnimation ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L2
.L1:
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
.L2:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_singleFrameDuration ; jsig I>I
    add rsp, 8
    test rax, rax
    jl .L4
    push qword [rbp+16]
    call f_GDGameLayer__uget_singleFrameElapsed ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_singleFrameDuration ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L4
    mov eax, 1
    jmp .L5
.L4:
    xor eax, eax
.L5:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_resetAnimation_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+16]
    push 0
    call f_GDGameLayer__uset_pausedFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDGameLayer__uset_timedAnimation ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_resetFrameTime_1__hO__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_GDGameLayer__uget_resetAnimationBehavior ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_indexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_resetAnimation_2__hAI ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_animate_1__pL: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_velocityBehavior ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_velocityInterface ; jsig I>I
    add rsp, 8
    push rax
    push 30
    push 100
    call f_jm_reduce_3__hOII ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_video__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_GDVideoTimeline__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_video__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-32]
    push qword [rbp-16]
    call f_jm_advance_1__hL__xlong ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_strip_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+24]
    push qword [rbp-32]
    call f_jm_offset_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_changeFrame_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L7
.L2:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameLayer__uget_animationPaused ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp+24]
    call f_jm_getIndexedAnimationInterface_0 ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jm_getFrame_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_pausedFrame ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L13
    push qword [rbp+24]
    call f_GDGameLayer__uget_pausedFrame ; jsig I>I
    add rsp, 8
    test rax, rax
    jl .L13
    push qword [rbp+24]
    call f_GDGameLayer__uget_pausedFrame ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_getSize_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L13
    mov eax, 1
    jmp .L14
.L13:
    xor eax, eax
.L14:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-32]
    push qword [rbp+24]
    call f_GDGameLayer__uget_pausedFrame ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setFrame_1__hI ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    jmp .L16
.L12:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
.L16:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L18
.L10:
    push qword [rbp+24]
    call f_GDGameLayer__uget_dimensionalBehavior ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_animate_3__hOAL ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
.L18:
.L9:
.L7:
    push qword [rbp+24]
    call f_GDGameLayer__uget_primitiveDrawing ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_nextFrame_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_updateRotation_1__pL: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_dimensionalBehavior ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_updateRotation_2__hOL ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setScaleWidth_1__pD: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jsetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+24]
    call f_GDCameraProjection__s_getInstance_0 ; jsig >I
    push rax
    call f_jm_supportsWidthScale_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp+24]
    call f_GDGameLayer__uget_scalableProcessor ; jsig I>I
    add rsp, 8
    push rax
    call f_ScalableBaseProcessor__s_getInstance_0 ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L2
    mov eax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
    push rax
    call f_GDGameLayer__uset_projectWidth ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameLayer__uget_projectWidth ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp+24]
    call f_jm_setScalable_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp+24]
    push 0
    call f_jm_updateGDObject_1__hL__xlong ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
.L5:
    push qword [rbp+24]
    call f_jm_updateSize_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setScalable_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+16]
    push 0
    call f_GDGameLayer__uset_projectWidth ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_scalableProcessor ; jsig I>I
    add rsp, 8
    push rax
    call f_ScalableBaseProcessor__s_getInstance_0 ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    xor eax, eax
    mov [rbp-24], rax
    mov rax, 1
    mov [rbp-32], rax
.L3:
    cmp qword [rbp-32], 0
    jnz .L5
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    mov [rbp-24], rax
.L5:
    mov qword [rbp-32], 0
    mov rax, [rbp-24]
    cmp rax, [rbp-16]
    jl .L6
    jmp .L4
.L6:
    push qword [rbp+16]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, 4617315517961601024 ; 5.0
    push rax
    mov rax, 4617315517961601024 ; 5.0
    push rax
    call f_jm_setMaxScale_2__hDD ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    jmp .L3
.L4:
    jmp .L8
.L1:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    push qword [rbp+16]
    call f_ScalableProcessor__s_getInstance_0 ; jsig >I
    push rax
    call f_GDGameLayer__uset_scalableProcessor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_isDestination_1__pO__xGDGameLayer: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_RuntimeException__new_0 ; jsig >I
    push rax
    call f_jthrow ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_AnimationFrameCount_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_getIndexedAnimationInterface_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getSize_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_paint_1__pO__xGraphics: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDGameLayer__uget_viewOriginX ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_viewOriginY ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_paintView_4__hOIIZ__xGraphics_int_int_boolean ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_paintView_4__pOIIZ__xGraphics_int_int_boolean: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 152
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_maskSource ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+48]
    call f_GDGameLayer__uget_spriteMask ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    mov rax, [rbp-48]
    cmp rax, [rbp+48]
    je .L5
    push qword [rbp-48]
    call f_jgetf_maskSource__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-48]
    call f_jgetf_assignment__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_maskAssignment ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L3
.L5:
    mov eax, 1
    jmp .L4
.L3:
    xor eax, eax
.L4:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jm_paintContents_4__hOIIZ__xGraphics_int_int_boolean__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L2:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
.L7:
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp-56]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp-56]
    call f_jgetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-56]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp-56]
    call f_jgetf_scaleY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    cmp qword [rbp-64], 0
    jle .L13
    cmp qword [rbp-72], 0
    jg .L12
.L13:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp-48]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-40], 0
    jz .L14
    mov rax, [rbp-24]
    jmp .L15
.L14:
    push qword [rbp-48]
    call f_jgetf_viewOriginX__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
.L15:
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-64]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-56]
    call f_jgetf_maskAnchorX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    push qword [rbp-48]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-40], 0
    jz .L17
    mov rax, [rbp-32]
    jmp .L18
.L17:
    push qword [rbp-48]
    call f_jgetf_viewOriginY__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
.L18:
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-72]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-56]
    call f_jgetf_maskAnchorY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
    push qword [rbp-16]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
    push qword [rbp-16]
    call f_jm_getClipHeight_0 ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    call f_GDCameraProjection__s_getInstance_0 ; jsig >I
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
    push qword [rbp-128]
    push qword [rbp-16]
    push qword [rbp-80]
    push qword [rbp-88]
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_clipViewport_5__hOIIII__xGraphics_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
    call f_jr_lmark ; jsig >I
    mov [rbp-144], rax
.L26:
.L28:
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jm_paintContents_4__hOIIZ__xGraphics_int_int_boolean__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L30
    jmp .L29
.L30:
    jmp .L29
    jmp .L28
.L29:
    push qword [rbp-144]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L27
    jmp .L26
.L27:
    push qword [rbp-144]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-128]
    push qword [rbp-16]
    push qword [rbp-136]
    push qword [rbp-96]
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp-120]
    call f_jm_restoreViewport_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIIII>I
    add rsp, 56
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
    push qword [rbp-152]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-144]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 498e261d32a1180c0703 5 112 97 105 110 116
f_GDGameLayer__m_paintContents_4__pOIIZ__xGraphics_int_int_boolean: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 224
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_sceneLayerVisible ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_transition ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp+48]
    call f_GDGameLayer__uget_transition ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L4
.L2:
    cmp qword [g_jexc], 0
    je .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
.L4:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_lightMap ; jsig I>I
    add rsp, 8
    push rax
    call f_GDLightMap__sget_NONE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp+48]
    call f_GDGameLayer__uget_lightMap ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L8
.L6:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_chatBubble ; jsig I>I
    add rsp, 8
    push rax
    call f_GDChatBubble__sget_NONE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp+48]
    call f_GDGameLayer__uget_chatBubble ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp+48]
    call f_jm_paint_2__hOO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L12
.L10:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
.L12:
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
.L14:
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp+48]
    push qword [rbp-16]
    call f_MultiPlayerGameLayer__m_paintFirst_1__hO__xGraphics ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L15
.L16:
    push qword [rbp+48]
    call f_jm_getViewPosition_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L15
.L17:
    push qword [rbp-64]
    call f_jm_getX_0 ; jsig I>I
    add rsp, 8
    sub rax, [rbp-24]
    movsxd rax, eax
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L15
.L18:
    push qword [rbp-64]
    call f_jm_getY_0 ; jsig I>I
    add rsp, 8
    sub rax, [rbp-32]
    movsxd rax, eax
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L15
.L19:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_strokeSurface ; jsig I>I
    add rsp, 8
    push rax
    call f_GDStrokeSurface__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp+48]
    call f_GDGameLayer__uget_strokeSurface ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L15
.L21:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L22
.L20:
    cmp qword [g_jexc], 0
    je .L23
    jmp .L15
.L23:
.L22:
    push qword [rbp-8]
    cmp qword [rbp-40], 0
    jnz .L25
    push qword [rbp+48]
    call f_GDGameLayer__uget_renderView ; jsig I>I
    add rsp, 8
    push rax
    call f_GDRenderView__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L25
    push qword [rbp+48]
    call f_GDGameLayer__uget_renderView ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_paint_5__hOIIII__xGraphics_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    test rax, rax
    jz .L25
    mov eax, 1
    jmp .L26
.L25:
    xor eax, eax
.L26:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L27
.L24:
    cmp qword [g_jexc], 0
    je .L28
    jmp .L15
.L28:
.L27:
    cmp qword [rbp-40], 0
    jz .L29
    mov rax, 4607182418800017408 ; 1.0
    jmp .L30
.L29:
    push qword [rbp+48]
    call f_GDGameLayer__uget_viewZoom ; jsig I>I
    add rsp, 8
.L30:
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    call f_GDCameraProjection__s_getInstance_0 ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L31
    jmp .L15
.L31:
    push qword [rbp+48]
    call f_GDGameLayer__uget_projectWidth ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L32
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    jmp .L33
.L32:
    mov rax, 4607182418800017408 ; 1.0
.L33:
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L34
    jmp .L15
.L34:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L35
    jne .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L35:
    mov rax, 4607182418800017408 ; 1.0
    mov rcx, rax
    mov rax, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L36
    jne .L36
    mov rax, [rbp-16]
    jmp .L37
.L36:
    push qword [rbp-96]
    push qword [rbp-16]
    push qword [rbp-104]
    push qword [rbp-72]
    call f_jm_scaleWidth_3__hODI__xGraphics_float_int ; jsig IIII>I
    add rsp, 32
.L37:
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L38
    jmp .L15
.L38:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_mirrored ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L39
    push qword [rbp-96]
    push qword [rbp-16]
    push qword [rbp-88]
    push qword [rbp-80]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_reflect_4__hODII__xGraphics_double_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L40
    jmp .L15
.L40:
    jmp .L41
.L39:
    mov rax, 4607182418800017408 ; 1.0
    mov rcx, rax
    mov rax, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L43
    je .L42
.L43:
    push qword [rbp-96]
    push qword [rbp-16]
    push qword [rbp-88]
    call f_jm_transform_2__hOD__xGraphics_double ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L44
    jmp .L15
.L44:
.L42:
.L41:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_sliderAngle ; jsig I>I
    add rsp, 8
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L45
    push qword [rbp-96]
    push qword [rbp-16]
    push qword [rbp-88]
    push qword [rbp+48]
    call f_GDGameLayer__uget_sliderAngle ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-72]
    push rax
    push qword [rbp+48]
    call f_jm_getX2_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-80]
    push rax
    push qword [rbp+48]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_rotateSlider_5__hODIUU ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L46
    jmp .L15
.L46:
.L45:
    push qword [rbp+48]
    call f_GDGameLayer__uget_recolorizer ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L47
    mov rax, [rbp-120]
    push rax
    call f_GDRecolorizer__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L49
    push qword [rbp+48]
    call f_GDGameLayer__uget_worldImage ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    jmp .L50
.L49:
    push qword [rbp+48]
    call f_GDGameLayer__uget_tiledImage ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L53
    push qword [rbp+48]
    call f_GDGameLayer__uget_panelMargins ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L51
.L53:
    mov eax, 1
    jmp .L52
.L51:
    xor eax, eax
.L52:
.L50:
    test rax, rax
    jz .L47
    mov eax, 1
    jmp .L48
.L47:
    xor eax, eax
.L48:
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L54
    jmp .L15
.L54:
    cmp qword [rbp-128], 0
    jz .L55
    push qword [rbp-96]
    push qword [rbp-16]
    xor eax, eax
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 4643176031446892544 ; 255.0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_beginOpacity_2__hOD__xGraphics_float ; jsig III>I
    add rsp, 24
    jmp .L56
.L55:
    mov rax, 4607182418800017408 ; 1.0
.L56:
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L57
    jmp .L15
.L57:
    call f_jr_lmark ; jsig >I
    mov [rbp-144], rax
    xor eax, eax
    mov [rbp-152], rax
.L58:
.L60:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_field ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L62
    push qword [rbp+48]
    call f_GDGameLayer__uget_field ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paintFill_1__hO__xGraphics ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L63
    jmp .L61
.L63:
    jmp .L64
.L62:
    cmp qword [g_jexc], 0
    je .L65
    jmp .L61
.L65:
.L64:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_fieldMask ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L67
    push qword [rbp+48]
    call f_GDGameLayer__uget_worldImage ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L67
    mov eax, 1
    jmp .L68
.L67:
    xor eax, eax
.L68:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L66
    push qword [rbp+48]
    call f_GDGameLayer__uget_fieldMask ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    push qword [rbp+48]
    call f_GDGameLayer__uget_worldImage ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_4__hOOII ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L69
    jmp .L61
.L69:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L70
.L66:
    cmp qword [g_jexc], 0
    je .L71
    jmp .L61
.L71:
.L70:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_emitters ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L72
    push qword [rbp+48]
    call f_GDGameLayer__uget_emitters ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L73
    jmp .L61
.L73:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L74
.L72:
    cmp qword [g_jexc], 0
    je .L75
    jmp .L61
.L75:
.L74:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_pathOverlay ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPathMotion__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L76
    push qword [rbp+48]
    call f_GDGameLayer__uget_pathOverlay ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_4__hOOII ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L77
    jmp .L61
.L77:
    jmp .L78
.L76:
    cmp qword [g_jexc], 0
    je .L79
    jmp .L61
.L79:
.L78:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_viewControl ; jsig I>I
    add rsp, 8
    push rax
    call f_GDViewControl__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L80
    push qword [rbp+48]
    call f_GDGameLayer__uget_viewControl ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L81
    jmp .L61
.L81:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L82
.L80:
    cmp qword [g_jexc], 0
    je .L83
    jmp .L61
.L83:
.L82:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_dialogueBox ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L84
    push qword [rbp+48]
    call f_GDGameLayer__uget_dialogueBox ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_paint_5__hOIIII__xGraphics_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L85
    jmp .L61
.L85:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L86
.L84:
    cmp qword [g_jexc], 0
    je .L87
    jmp .L61
.L87:
.L86:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gameOverDialog ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameOverDialog__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L88
    push qword [rbp+48]
    call f_GDGameLayer__uget_gameOverDialog ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_paint_5__hOIIII__xGraphics_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L89
    jmp .L61
.L89:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L90
.L88:
    cmp qword [g_jexc], 0
    je .L91
    jmp .L61
.L91:
.L90:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_questPanel ; jsig I>I
    add rsp, 8
    push rax
    call f_Panel__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L92
    push qword [rbp+48]
    call f_GDGameLayer__uget_questPanel ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L93
    jmp .L61
.L93:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L94
.L92:
    cmp qword [g_jexc], 0
    je .L95
    jmp .L61
.L95:
.L94:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_characterSelector ; jsig I>I
    add rsp, 8
    push rax
    call f_GDCharacterSelector__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L96
    push qword [rbp+48]
    call f_GDGameLayer__uget_characterSelector ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L97
    jmp .L61
.L97:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L98
.L96:
    cmp qword [g_jexc], 0
    je .L99
    jmp .L61
.L99:
.L98:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_weaponHud ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWeaponHud__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L100
    push qword [rbp+48]
    call f_GDGameLayer__uget_weaponHud ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_System__s_currentTimeMillis_0 ; jsig >I
    push rax
    call f_jm_paint_4__hOIIL__xGraphics_int_int_long ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L101
    jmp .L61
.L101:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L102
.L100:
    cmp qword [g_jexc], 0
    je .L103
    jmp .L61
.L103:
.L102:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gamepadTester ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L104
    push qword [rbp+48]
    call f_GDGameLayer__uget_gamepadTester ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp+48]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_4__hOOII ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L105
    jmp .L61
.L105:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L106
.L104:
    cmp qword [g_jexc], 0
    je .L107
    jmp .L61
.L107:
.L106:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_upgradePicker ; jsig I>I
    add rsp, 8
    push rax
    call f_GDUpgradePicker__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L108
    push qword [rbp+48]
    call f_GDGameLayer__uget_upgradePicker ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_paint_5__hOIIII__xGraphics_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L109
    jmp .L61
.L109:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L110
.L108:
    cmp qword [g_jexc], 0
    je .L111
    jmp .L61
.L111:
.L110:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_abilities ; jsig I>I
    add rsp, 8
    push rax
    call f_GDAbilityBar__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L112
    push qword [rbp+48]
    call f_GDGameLayer__uget_abilities ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L113
    jmp .L61
.L113:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L114
.L112:
    cmp qword [g_jexc], 0
    je .L115
    jmp .L61
.L115:
.L114:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_buttonEffect ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L117
    push qword [rbp+48]
    call f_GDGameLayer__uget_buttonEffect ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    test rax, rax
    jz .L117
    mov eax, 1
    jmp .L118
.L117:
    xor eax, eax
.L118:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L116
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L119
.L116:
    cmp qword [g_jexc], 0
    je .L120
    jmp .L61
.L120:
.L119:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_scrollView ; jsig I>I
    add rsp, 8
    push rax
    call f_GDScrollView__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L121
    push qword [rbp+48]
    call f_GDGameLayer__uget_scrollView ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L122
    jmp .L61
.L122:
    mov qword [rbp-152], 3
    jmp .L59
    jmp .L123
.L121:
    cmp qword [g_jexc], 0
    je .L124
    jmp .L61
.L124:
.L123:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_styledText ; jsig I>I
    add rsp, 8
    push rax
    call f_GDRichText__sget_NONE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L126
    push qword [rbp+48]
    call f_GDGameLayer__uget_styledText ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp+48]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_4__hOOII ; jsig IIIII>I
    add rsp, 40
    test rax, rax
    jz .L126
    mov eax, 1
    jmp .L127
.L126:
    xor eax, eax
.L127:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L125
    push qword [rbp+48]
    call f_GDGameLayer__uget_primitiveDrawing ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paintXY_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L128
    jmp .L61
.L128:
    jmp .L129
.L125:
    cmp qword [g_jexc], 0
    je .L130
    jmp .L61
    jmp .L131
.L130:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_worldImage ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jg .L135
    mov rax, [rbp-120]
    push rax
    call f_GDRecolorizer__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L133
.L135:
    mov eax, 1
    jmp .L134
.L133:
    xor eax, eax
.L134:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L132
    call f_jr_lmark ; jsig >I
    mov [rbp-160], rax
    mov rax, [rbp-120]
    push rax
    call f_GDRecolorizer__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L136
    push qword [rbp+48]
    call f_GDGameLayer__uget_worldImage ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    jmp .L137
.L136:
    push qword [rbp-120]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_jm_getIndexedAnimationInterface_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getFrame_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_frame_2__hII__xint_int ; jsig III>I
    add rsp, 24
.L137:
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L138
    jmp .L61
.L138:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_pathFrame ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L139
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L140
    jmp .L61
.L140:
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-184], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L141
    jmp .L61
.L141:
    push qword [rbp-168]
    push qword [rbp-16]
    mov rax, [rbp-72]
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_pathOriginX ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-176]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-80]
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_pathOriginY ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-184]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-176]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-184]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_draw_6__hOIIIII__xGraphics_int_int_short_int_int ; jsig IIIIIII>I
    add rsp, 56
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L142
    jmp .L61
.L142:
    jmp .L143
.L139:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_panelMargins ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L144
    push qword [rbp-168]
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_panelMargins ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_panelTiled ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_panel_7__hOIIIIAZ ; jsig IIIIIIII>I
    add rsp, 64
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L145
    jmp .L61
.L145:
    jmp .L146
.L144:
    cmp qword [g_jexc], 0
    je .L147
    jmp .L61
    jmp .L148
.L147:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_tiledImage ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L149
    push qword [rbp-168]
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_textureOffsetX ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_textureOffsetY ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_tile_8__hOIIIIIII__xGraphics_int_int_int_int_int_int_int ; jsig IIIIIIIII>I
    add rsp, 72
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L150
    jmp .L61
.L150:
    jmp .L151
.L149:
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_basicColor__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_BasicColorFactory__s_getInstance_0 ; jsig >I
    push rax
    call f_jgetf_NULL_COLOR ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L152
    mov rax, 16777215
    jmp .L153
.L152:
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_basicColor__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_intValue_0 ; jsig I>I
    add rsp, 8
    and rax, 16777215
.L153:
    mov [rbp-176], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L154
    jmp .L61
.L154:
    push 0
    push 255
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-184], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L155
    jmp .L61
.L155:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_worldImage ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_sharedFrame__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L157
    push qword [rbp+48]
    call f_GDGameLayer__uget_worldImage ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L157
    mov rax, [rbp-120]
    push rax
    call f_GDRecolorizer__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L157
    cmp qword [rbp-176], 16777215
    jne .L157
    cmp qword [rbp-184], 255
    jne .L157
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L157
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jm_getSource_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L157
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jm_getSource_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L157
    mov eax, 1
    jmp .L158
.L157:
    xor eax, eax
.L158:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L156
    push qword [rbp-16]
    push qword [rbp-168]
    call f_jm_getSource_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-80]
    call f_Graphics__sget_LEFT ; jsig >I
    push rax
    call f_Graphics__sget_TOP ; jsig >I
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_drawImage_4__hOIII ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L159
    jmp .L61
.L159:
    jmp .L160
.L156:
    cmp qword [g_jexc], 0
    je .L161
    jmp .L61
    jmp .L162
.L161:
    push qword [rbp-168]
    push qword [rbp-16]
    mov rax, [rbp-72]
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_skeleton ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_offsetX_1__hI__xint ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-80]
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_skeleton ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_offsetY_1__hI__xint ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-184]
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    or rax, [rbp-176]
    push rax
    call f_jm_draw_7__hOIIIIII__xGraphics_int_int_short_int_int_int ; jsig IIIIIIII>I
    add rsp, 64
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L163
    jmp .L61
.L163:
.L162:
.L160:
.L151:
.L148:
.L146:
.L143:
    push qword [rbp-160]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L164
.L132:
    cmp qword [g_jexc], 0
    je .L165
    jmp .L61
    jmp .L166
.L165:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_bitmapText ; jsig I>I
    add rsp, 8
    push rax
    call f_GDBitmapText__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L167
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_centeredTextBox ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L168
    call f_jr_lmark ; jsig >I
    mov [rbp-160], rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_TextInterface ; jsig I>I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L169
    jmp .L61
.L169:
    mov rax, [rbp-72]
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-176], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L170
    jmp .L61
.L170:
    mov rax, [rbp-80]
    push rax
    push qword [rbp-168]
    call f_jm_getFontHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-184], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L171
    jmp .L61
.L171:
    push qword [rbp+48]
    call f_GDGameLayer__uget_indexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-112]
    push qword [rbp-176]
    push qword [rbp-184]
    call f_jm_paintXY_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L172
    jmp .L61
.L172:
    push qword [rbp-160]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L173
.L168:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_spriteRasterWidth ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L174
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L175
    jmp .L61
.L175:
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L176
    jmp .L61
.L176:
    push qword [rbp-112]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L177
    jmp .L61
.L177:
    push qword [rbp-112]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    mov [rbp-184], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L178
    jmp .L61
.L178:
    push qword [rbp-112]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
    mov [rbp-192], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L179
    jmp .L61
.L179:
    push qword [rbp-112]
    call f_jm_getClipHeight_0 ; jsig I>I
    add rsp, 8
    mov [rbp-200], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L180
    jmp .L61
.L180:
    push qword [rbp-96]
    push qword [rbp-112]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp-160]
    push qword [rbp-168]
    call f_jm_clipViewport_5__hOIIII__xGraphics_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-208], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L181
    jmp .L61
.L181:
    call f_jr_lmark ; jsig >I
    mov [rbp-216], rax
.L182:
.L184:
    push qword [rbp-96]
    push qword [rbp-112]
    push qword [rbp-72]
    push qword [rbp-80]
    mov rax, [rbp-160]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_spriteRasterWidth ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, [rbp-168]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_spriteRasterHeight ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jm_viewport_5__hOIIDD__xGraphics_int_int_float_float ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-224], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L186
    jmp .L185
.L186:
    push qword [rbp+48]
    call f_GDGameLayer__uget_indexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-112]
    cmp qword [rbp-224], 0
    jz .L187
    xor eax, eax
    jmp .L188
.L187:
    mov rax, [rbp-72]
.L188:
    push rax
    cmp qword [rbp-224], 0
    jz .L189
    xor eax, eax
    jmp .L190
.L189:
    mov rax, [rbp-80]
.L190:
    push rax
    call f_jm_paintXY_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L191
    jmp .L185
.L191:
    jmp .L185
    jmp .L184
.L185:
    push qword [rbp-216]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L183
    jmp .L182
.L183:
    push qword [rbp-216]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-224], rax
    push qword [rbp-224]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-96]
    push qword [rbp-112]
    push qword [rbp-208]
    push qword [rbp-176]
    push qword [rbp-184]
    push qword [rbp-192]
    push qword [rbp-200]
    call f_jm_restoreViewport_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIIII>I
    add rsp, 56
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L192
    jmp .L61
.L192:
    push qword [rbp-224]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-216]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L193
    jmp .L61
.L193:
    jmp .L194
.L174:
    push qword [rbp+48]
    call f_GDGameLayer__uget_indexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-112]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paintXY_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L195
    jmp .L61
.L195:
.L194:
.L173:
    push qword [rbp+48]
    call f_GDGameLayer__uget_primitiveDrawing ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paintXY_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L196
    jmp .L61
.L196:
    jmp .L197
.L167:
    cmp qword [g_jexc], 0
    je .L198
    jmp .L61
    jmp .L199
.L198:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L201
    mov eax, 1
    jmp .L202
.L201:
    xor eax, eax
.L202:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L200
    push qword [rbp+48]
    call f_GDGameLayer__uget_bitmapText ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L203
    jmp .L61
.L203:
    jmp .L204
.L200:
    cmp qword [g_jexc], 0
    je .L205
    jmp .L61
.L205:
.L204:
.L199:
.L197:
.L166:
.L164:
.L131:
.L129:
    jmp .L61
    jmp .L60
.L61:
    push qword [rbp-144]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L59
    jmp .L58
.L59:
    push qword [rbp-144]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-128], 0
    jz .L206
    push qword [rbp-96]
    push qword [rbp-16]
    push qword [rbp-136]
    call f_jm_endOpacity_2__hOD__xGraphics_float ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L207
    jmp .L15
.L207:
.L206:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_sliderAngle ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L211
    push qword [rbp+48]
    call f_GDGameLayer__uget_mirrored ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L211
    mov rax, 4607182418800017408 ; 1.0
    mov rcx, rax
    mov rax, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L212
    je .L209
.L212:
.L211:
    mov eax, 1
    jmp .L210
.L209:
    xor eax, eax
.L210:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L208
    push qword [rbp-96]
    push qword [rbp-16]
    mov rax, 4607182418800017408 ; 1.0
    push rax
    call f_jm_transform_2__hOD__xGraphics_double ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L213
    jmp .L15
.L213:
.L208:
    push qword [rbp-160]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-144]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L214
    jmp .L15
.L214:
    cmp qword [rbp-152], 3
    jne .L215
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L215:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_titleMenu ; jsig I>I
    add rsp, 8
    push rax
    call f_GDTitleMenu__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L216
    push qword [rbp+48]
    call f_GDGameLayer__uget_titleMenu ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L217
    jmp .L15
.L217:
    jmp .L218
.L216:
    cmp qword [g_jexc], 0
    je .L219
    jmp .L15
.L219:
.L218:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_dialog ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L220
    push qword [rbp+48]
    call f_GDGameLayer__uget_dialog ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L221
    jmp .L15
.L221:
    jmp .L222
.L220:
    cmp qword [g_jexc], 0
    je .L223
    jmp .L15
.L223:
.L222:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_shop ; jsig I>I
    add rsp, 8
    push rax
    call f_GDShopDialog__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L224
    push qword [rbp+48]
    call f_GDGameLayer__uget_shop ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L225
    jmp .L15
.L225:
    jmp .L226
.L224:
    cmp qword [g_jexc], 0
    je .L227
    jmp .L15
.L227:
.L226:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_floatingLabel ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L228
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp+48]
    call f_GDGameLayer__uget_floatingLabel ; jsig I>I
    add rsp, 8
    push rax
    call f_GDShopDialog__s_paintNotice_4__hOIIS__xGraphics_int_int_String ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L229
    jmp .L15
.L229:
    jmp .L230
.L228:
    cmp qword [g_jexc], 0
    je .L231
    jmp .L15
.L231:
.L230:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_selector ; jsig I>I
    add rsp, 8
    push rax
    call f_GDLevelSelector__sget_NONE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L232
    push qword [rbp+48]
    call f_GDGameLayer__uget_selector ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L233
    jmp .L15
.L233:
    jmp .L234
.L232:
    cmp qword [g_jexc], 0
    je .L235
    jmp .L15
.L235:
.L234:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDGameLayer__uget_minimap ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMinimap__sget_NONE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L236
    push qword [rbp+48]
    call f_GDGameLayer__uget_minimap ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L237
    jmp .L15
.L237:
    jmp .L238
.L236:
    cmp qword [g_jexc], 0
    je .L239
    jmp .L15
.L239:
.L238:
    push qword [rbp-8]
    cmp qword [rbp-40], 0
    jnz .L241
    call f_AndroidUtil__s_isAndroid_0 ; jsig >I
    test rax, rax
    jnz .L241
    push qword [rbp+48]
    call f_GDGameLayer__uget_bitmapText ; jsig I>I
    add rsp, 8
    push rax
    call f_GDBitmapText__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L241
    push qword [rbp+48]
    call f_GDGameLayer__uget_worldImage ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L241
    mov eax, 1
    jmp .L242
.L241:
    xor eax, eax
.L242:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L240
    push qword [rbp+48]
    push qword [rbp-16]
    call f_jm_paintDebug_1__hO__xGraphics ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L243
    jmp .L15
.L243:
    jmp .L244
.L240:
    cmp qword [g_jexc], 0
    je .L245
    jmp .L15
.L245:
.L244:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L15
    jmp .L14
.L15:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L246
    push jcid_Exception
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L246
    call f_jr_excTake ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+48]
    call f_GDGameLayer__uget_logUtil ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDGameLayer__uget_commonStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    lea rax, [jlso_498e261d32a1180c0703]
    shr rax, 3
    push rax
    push qword [rbp-56]
    call f_jm_put_4__hUOSO ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L247
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L247:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L246:
    cmp qword [g_jexc], 0
    je .L248
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L248:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 9c6a4d94311f313b672a 11 112 97 105 110 116 84 104 114 101 101 100
f_GDGameLayer__m_paintThreed_1__pO__xGraphics: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameLayer__uget_sceneLayerVisible ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
.L2:
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+24]
    call f_jm_getViewPosition_0 ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L3
.L4:
    push qword [rbp-40]
    call f_jm_getX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_viewOriginX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L3
.L5:
    push qword [rbp-40]
    call f_jm_getY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_viewOriginY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L3
.L6:
    push qword [rbp-40]
    call f_jm_getZ_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L3
.L7:
    push qword [rbp+24]
    call f_GDGameLayer__uget_indexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jm_paintThreedXYZ_4__hOIII__xGraphics_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L3
.L8:
    push qword [rbp+24]
    call f_GDGameLayer__uget_primitiveDrawing ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jm_paintThreedXYZ_4__hOIII__xGraphics_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L3
.L9:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L3
    jmp .L2
.L3:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L10
    push jcid_Exception
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    call f_jr_excTake ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    call f_GDGameLayer__uget_logUtil ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_commonStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    lea rax, [jlso_9c6a4d94311f313b672a]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_put_4__hUOSO ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L10:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_paintPoints_1__pO__xGraphics: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_paintAngle_2__pIO__xshort_Graphics: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    mov rax, [rbp-16]
    mov [rbp-32], rax
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_paintDebug_1__pO__xGraphics: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameLayer__uget_sceneLayerVisible ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+24]
    push qword [rbp-16]
    call f_MultiPlayerGameLayer__m_paintDebug_1__hO__xGraphics ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+24]
    call f_jm_getCollidableInferface_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_paint_2__hOO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setBasicColor_1__pO__xBasicColor: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_setBasicColorP_1__hO__xBasicColor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setBackgroundBasicColor_1__pO__xBasicColor: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_setBackgroundBasicColorP_1__hO__xBasicColor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setText_1__pI: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setText_1__hS__xString ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setText_1__pS: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_TextInterface ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    cmp qword [rbp-16], 0
    jne .L2
    push qword [rbp-24]
    push qword [rbp+24]
    call f_GDGameLayer__uget_stringUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_textChangeListener ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setTextWithOnMeasure_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    jmp .L4
.L2:
    push qword [rbp-24]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDGameLayer__uget_textChangeListener ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setTextWithOnMeasure_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_onMeasure_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_RuntimeException__new_0 ; jsig >I
    push rax
    call f_jthrow ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_Text_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_textEntryActive ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_textEntryValue ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_GDGameLayer__uget_initIndexedAnimationInterfaceArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_TextInterface ; jsig I>I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_getText_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_getDimensionalBehavior_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameLayer__uget_dimensionalBehavior ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_setValue_1__pI: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_RuntimeException__new_0 ; jsig >I
    push rax
    call f_jthrow ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_Value_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_RuntimeException__new_0 ; jsig >I
    push rax
    call f_jthrow ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_toStringAppend_1__pO__xStringMaker: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_MultiPlayerGameLayer__m_toStringAppend_1__hO__xStringMaker ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameLayer__uget_dimensionalBehavior ; jsig I>I
    add rsp, 8
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp+24]
    call f_GDGameLayer__uget_dimensionalBehavior ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_toString_2__hOO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
.L2:
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDGameLayer__uget_gdObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameLayer__m_toString_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_StringMaker__new_0 ; jsig >I
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jm_toStringAppend_1__hO__xStringMaker ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass MoveProcessor extends Processor
; jfield MoveProcessor jouter gameLayer
; jreflect MoveProcessor gameLayer:18:GDGameLayer
; jfref MoveProcessor jouter:GDGameLayer gameLayer:GDGameLayer
; jouter MoveProcessor GDGameLayer
section .data
g_MoveProcessor__sinit: dq 0
section .text
f_MoveProcessor__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_MoveProcessor__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_MoveProcessor__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_Processor__clinit ; jsig >I
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_MoveProcessor__initFields: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_MoveProcessor__init_2: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+32]
    push qword [rbp+24]
    call f_MoveProcessor__uset_jouter ; jsig II>I
    add rsp, 16
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+32]
    call f_Processor__init_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+32]
    call f_MoveProcessor__initFields ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_MoveProcessor__uset_gameLayer ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_MoveProcessor__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_MoveProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_MoveProcessor
    push jsize_MoveProcessor
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_MoveProcessor__init_2 ; jsig III>I
    add rsp, 24
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_MoveProcessor__m_processt_1__pL: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_MoveProcessor__uget_gameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_move_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass MoveAndUpdateProcessor extends Processor
; jfield MoveAndUpdateProcessor jouter gameLayer
; jreflect MoveAndUpdateProcessor gameLayer:18:GDGameLayer
; jfref MoveAndUpdateProcessor jouter:GDGameLayer gameLayer:GDGameLayer
; jouter MoveAndUpdateProcessor GDGameLayer
section .data
g_MoveAndUpdateProcessor__sinit: dq 0
section .text
f_MoveAndUpdateProcessor__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_MoveAndUpdateProcessor__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_MoveAndUpdateProcessor__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_Processor__clinit ; jsig >I
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_MoveAndUpdateProcessor__initFields: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_MoveAndUpdateProcessor__init_2: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+32]
    push qword [rbp+24]
    call f_MoveAndUpdateProcessor__uset_jouter ; jsig II>I
    add rsp, 16
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+32]
    call f_Processor__init_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+32]
    call f_MoveAndUpdateProcessor__initFields ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_MoveAndUpdateProcessor__uset_gameLayer ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_MoveAndUpdateProcessor__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_MoveAndUpdateProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_MoveAndUpdateProcessor
    push jsize_MoveAndUpdateProcessor
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_MoveAndUpdateProcessor__init_2 ; jsig III>I
    add rsp, 24
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_MoveAndUpdateProcessor__m_processt_1__pL: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_MoveAndUpdateProcessor__uget_gameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_move_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+24]
    call f_MoveAndUpdateProcessor__uget_gameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_updateGDObject_1__hL__xlong ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GDTextChangeListener extends TextChangeListener
; jfield GDTextChangeListener jouter gameLayer
; jreflect GDTextChangeListener gameLayer:18:GDGameLayer
; jfref GDTextChangeListener jouter:GDGameLayer gameLayer:GDGameLayer
; jouter GDTextChangeListener GDGameLayer
section .data
g_GDTextChangeListener__sinit: dq 0
section .text
f_GDTextChangeListener__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDTextChangeListener__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDTextChangeListener__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_TextChangeListener__clinit ; jsig >I
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDTextChangeListener__initFields: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDTextChangeListener__init_2: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp+32]
    push qword [rbp+24]
    call f_GDTextChangeListener__uset_jouter ; jsig II>I
    add rsp, 16
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+32]
    call f_TextChangeListener__init_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+32]
    call f_GDTextChangeListener__initFields ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_GDTextChangeListener__uset_gameLayer ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDTextChangeListener__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDTextChangeListener__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDTextChangeListener
    push jsize_GDTextChangeListener
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDTextChangeListener__init_2 ; jsig III>I
    add rsp, 24
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDTextChangeListener__m_onMeasure_0: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDTextChangeListener__uget_gameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_centeredTextBox__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDTextChangeListener__uget_gameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_onMeasure_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

