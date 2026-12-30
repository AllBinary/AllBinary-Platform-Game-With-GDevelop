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
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0SpecialAnimationResources extends SpecialAnimation
; jfield GD0SpecialAnimationResources INVADER1_IMAGE_ARRAY_NAME INVADER1_ANIMATION_NAME INVADER1_PROCEDURAL_ANIMATION_NAME INVADER1_RECTANGLE_NAME INVADER2_IMAGE_ARRAY_NAME INVADER2_ANIMATION_NAME INVADER2_PROCEDURAL_ANIMATION_NAME INVADER2_RECTANGLE_NAME INVADER3_IMAGE_ARRAY_NAME INVADER3_ANIMATION_NAME INVADER3_PROCEDURAL_ANIMATION_NAME INVADER3_RECTANGLE_NAME SHIP_IMAGE_ARRAY_NAME SHIP_ANIMATION_NAME SHIP_PROCEDURAL_ANIMATION_NAME SHIP_RECTANGLE_NAME BACKGROUND_IMAGE_ARRAY_NAME BACKGROUND_ANIMATION_NAME BACKGROUND_PROCEDURAL_ANIMATION_NAME BACKGROUND_RECTANGLE_NAME BULLET_IMAGE_ARRAY_NAME BULLET_ANIMATION_NAME BULLET_PROCEDURAL_ANIMATION_NAME BULLET_RECTANGLE_NAME LEFT_IMAGE_ARRAY_NAME LEFT_ANIMATION_NAME LEFT_PROCEDURAL_ANIMATION_NAME LEFT_RECTANGLE_NAME RIGHT_IMAGE_ARRAY_NAME RIGHT_ANIMATION_NAME RIGHT_PROCEDURAL_ANIMATION_NAME RIGHT_RECTANGLE_NAME FIRE_IMAGE_ARRAY_NAME FIRE_ANIMATION_NAME FIRE_PROCEDURAL_ANIMATION_NAME FIRE_RECTANGLE_NAME SCORETEXT_IMAGE_ARRAY_NAME SCORETEXT_ANIMATION_NAME SCORETEXT_PROCEDURAL_ANIMATION_NAME SCORETEXT_RECTANGLE_NAME SCORENUM_IMAGE_ARRAY_NAME SCORENUM_ANIMATION_NAME SCORENUM_PROCEDURAL_ANIMATION_NAME SCORENUM_RECTANGLE_NAME UFO_IMAGE_ARRAY_NAME UFO_ANIMATION_NAME UFO_PROCEDURAL_ANIMATION_NAME UFO_RECTANGLE_NAME BOMB_IMAGE_ARRAY_NAME BOMB_ANIMATION_NAME BOMB_PROCEDURAL_ANIMATION_NAME BOMB_RECTANGLE_NAME COUNT_IMAGE_ARRAY_NAME COUNT_ANIMATION_NAME COUNT_PROCEDURAL_ANIMATION_NAME COUNT_RECTANGLE_NAME BOMBTEXTNUM_IMAGE_ARRAY_NAME BOMBTEXTNUM_ANIMATION_NAME BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME BOMBTEXTNUM_RECTANGLE_NAME BASE_IMAGE_ARRAY_NAME BASE_ANIMATION_NAME BASE_PROCEDURAL_ANIMATION_NAME BASE_RECTANGLE_NAME
; jreflect GD0SpecialAnimationResources INVADER1_IMAGE_ARRAY_NAME:17:String INVADER1_ANIMATION_NAME:17:String INVADER1_PROCEDURAL_ANIMATION_NAME:17:String INVADER1_RECTANGLE_NAME:17:String INVADER2_IMAGE_ARRAY_NAME:17:String INVADER2_ANIMATION_NAME:17:String INVADER2_PROCEDURAL_ANIMATION_NAME:17:String INVADER2_RECTANGLE_NAME:17:String INVADER3_IMAGE_ARRAY_NAME:17:String INVADER3_ANIMATION_NAME:17:String INVADER3_PROCEDURAL_ANIMATION_NAME:17:String INVADER3_RECTANGLE_NAME:17:String SHIP_IMAGE_ARRAY_NAME:17:String SHIP_ANIMATION_NAME:17:String SHIP_PROCEDURAL_ANIMATION_NAME:17:String SHIP_RECTANGLE_NAME:17:String BACKGROUND_IMAGE_ARRAY_NAME:17:String BACKGROUND_ANIMATION_NAME:17:String BACKGROUND_PROCEDURAL_ANIMATION_NAME:17:String BACKGROUND_RECTANGLE_NAME:17:String BULLET_IMAGE_ARRAY_NAME:17:String BULLET_ANIMATION_NAME:17:String BULLET_PROCEDURAL_ANIMATION_NAME:17:String BULLET_RECTANGLE_NAME:17:String LEFT_IMAGE_ARRAY_NAME:17:String LEFT_ANIMATION_NAME:17:String LEFT_PROCEDURAL_ANIMATION_NAME:17:String LEFT_RECTANGLE_NAME:17:String RIGHT_IMAGE_ARRAY_NAME:17:String RIGHT_ANIMATION_NAME:17:String RIGHT_PROCEDURAL_ANIMATION_NAME:17:String RIGHT_RECTANGLE_NAME:17:String FIRE_IMAGE_ARRAY_NAME:17:String FIRE_ANIMATION_NAME:17:String FIRE_PROCEDURAL_ANIMATION_NAME:17:String FIRE_RECTANGLE_NAME:17:String SCORETEXT_IMAGE_ARRAY_NAME:17:String SCORETEXT_ANIMATION_NAME:17:String SCORETEXT_PROCEDURAL_ANIMATION_NAME:17:String SCORETEXT_RECTANGLE_NAME:17:String SCORENUM_IMAGE_ARRAY_NAME:17:String SCORENUM_ANIMATION_NAME:17:String SCORENUM_PROCEDURAL_ANIMATION_NAME:17:String SCORENUM_RECTANGLE_NAME:17:String UFO_IMAGE_ARRAY_NAME:17:String UFO_ANIMATION_NAME:17:String UFO_PROCEDURAL_ANIMATION_NAME:17:String UFO_RECTANGLE_NAME:17:String BOMB_IMAGE_ARRAY_NAME:17:String BOMB_ANIMATION_NAME:17:String BOMB_PROCEDURAL_ANIMATION_NAME:17:String BOMB_RECTANGLE_NAME:17:String COUNT_IMAGE_ARRAY_NAME:17:String COUNT_ANIMATION_NAME:17:String COUNT_PROCEDURAL_ANIMATION_NAME:17:String COUNT_RECTANGLE_NAME:17:String BOMBTEXTNUM_IMAGE_ARRAY_NAME:17:String BOMBTEXTNUM_ANIMATION_NAME:17:String BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME:17:String BOMBTEXTNUM_RECTANGLE_NAME:17:String BASE_IMAGE_ARRAY_NAME:17:String BASE_ANIMATION_NAME:17:String BASE_PROCEDURAL_ANIMATION_NAME:17:String BASE_RECTANGLE_NAME:17:String
; jfref GD0SpecialAnimationResources INVADER1_IMAGE_ARRAY_NAME:String INVADER1_ANIMATION_NAME:String INVADER1_PROCEDURAL_ANIMATION_NAME:String INVADER1_RECTANGLE_NAME:String INVADER2_IMAGE_ARRAY_NAME:String INVADER2_ANIMATION_NAME:String INVADER2_PROCEDURAL_ANIMATION_NAME:String INVADER2_RECTANGLE_NAME:String INVADER3_IMAGE_ARRAY_NAME:String INVADER3_ANIMATION_NAME:String INVADER3_PROCEDURAL_ANIMATION_NAME:String INVADER3_RECTANGLE_NAME:String SHIP_IMAGE_ARRAY_NAME:String SHIP_ANIMATION_NAME:String SHIP_PROCEDURAL_ANIMATION_NAME:String SHIP_RECTANGLE_NAME:String BACKGROUND_IMAGE_ARRAY_NAME:String BACKGROUND_ANIMATION_NAME:String BACKGROUND_PROCEDURAL_ANIMATION_NAME:String BACKGROUND_RECTANGLE_NAME:String BULLET_IMAGE_ARRAY_NAME:String BULLET_ANIMATION_NAME:String BULLET_PROCEDURAL_ANIMATION_NAME:String BULLET_RECTANGLE_NAME:String LEFT_IMAGE_ARRAY_NAME:String LEFT_ANIMATION_NAME:String LEFT_PROCEDURAL_ANIMATION_NAME:String LEFT_RECTANGLE_NAME:String RIGHT_IMAGE_ARRAY_NAME:String RIGHT_ANIMATION_NAME:String RIGHT_PROCEDURAL_ANIMATION_NAME:String RIGHT_RECTANGLE_NAME:String FIRE_IMAGE_ARRAY_NAME:String FIRE_ANIMATION_NAME:String FIRE_PROCEDURAL_ANIMATION_NAME:String FIRE_RECTANGLE_NAME:String SCORETEXT_IMAGE_ARRAY_NAME:String SCORETEXT_ANIMATION_NAME:String SCORETEXT_PROCEDURAL_ANIMATION_NAME:String SCORETEXT_RECTANGLE_NAME:String SCORENUM_IMAGE_ARRAY_NAME:String SCORENUM_ANIMATION_NAME:String SCORENUM_PROCEDURAL_ANIMATION_NAME:String SCORENUM_RECTANGLE_NAME:String UFO_IMAGE_ARRAY_NAME:String UFO_ANIMATION_NAME:String UFO_PROCEDURAL_ANIMATION_NAME:String UFO_RECTANGLE_NAME:String BOMB_IMAGE_ARRAY_NAME:String BOMB_ANIMATION_NAME:String BOMB_PROCEDURAL_ANIMATION_NAME:String BOMB_RECTANGLE_NAME:String COUNT_IMAGE_ARRAY_NAME:String COUNT_ANIMATION_NAME:String COUNT_PROCEDURAL_ANIMATION_NAME:String COUNT_RECTANGLE_NAME:String BOMBTEXTNUM_IMAGE_ARRAY_NAME:String BOMBTEXTNUM_ANIMATION_NAME:String BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME:String BOMBTEXTNUM_RECTANGLE_NAME:String BASE_IMAGE_ARRAY_NAME:String BASE_ANIMATION_NAME:String BASE_PROCEDURAL_ANIMATION_NAME:String BASE_RECTANGLE_NAME:String
section .data
g_GD0SpecialAnimationResources__sinit: dq 0
g_GD0SpecialAnimationResources__sv_instance: dq 0
section .text
f_GD0SpecialAnimationResources__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationResources__clinit ; jsig &gt;I
    push qword [g_GD0SpecialAnimationResources__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationResources__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0SpecialAnimationResources__sv_instance]
    push rax
    push qword [rbp+16]
    call f_jr_sset ; jsig II&gt;I
    add rsp, 16
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationResources__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0SpecialAnimationResources__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0SpecialAnimationResources__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_SpecialAnimation__clinit ; jsig &gt;I
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    lea rax, [g_GD0SpecialAnimationResources__sv_instance]
    push rax
    call f_GD0SpecialAnimationResources__new_0 ; jsig &gt;I
    push rax
    call f_jr_sset ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 5a403bee77b638e6ef87 20 73 110 118 97 100 101 114 49 95 105 109 97 103 101 95 97 114 114 97 121
; jstr aaa4884c74bb5bf73316 18 73 110 118 97 100 101 114 49 95 97 110 105 109 97 116 105 111 110
; jstr 450879e393464309c4d8 29 73 110 118 97 100 101 114 49 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr bf7d4533f34625db7d91 18 73 110 118 97 100 101 114 49 95 114 101 99 116 97 110 103 108 101
; jstr 40e2910ef51cc9a9b883 20 73 110 118 97 100 101 114 50 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 59e3b730b09d9e63e9ba 18 73 110 118 97 100 101 114 50 95 97 110 105 109 97 116 105 111 110
; jstr 61964062c176c8b1ad36 29 73 110 118 97 100 101 114 50 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr a08ca2d920c35d48c6de 18 73 110 118 97 100 101 114 50 95 114 101 99 116 97 110 103 108 101
; jstr 9db50eb4eeee1f232c2c 20 73 110 118 97 100 101 114 51 95 105 109 97 103 101 95 97 114 114 97 121
; jstr fc0a747eb855ecad04f3 18 73 110 118 97 100 101 114 51 95 97 110 105 109 97 116 105 111 110
; jstr 9ec929ee090b011c283f 29 73 110 118 97 100 101 114 51 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 47d8a2331c673378a21b 18 73 110 118 97 100 101 114 51 95 114 101 99 116 97 110 103 108 101
; jstr b5c57cf2d25e874b143f 16 83 104 105 112 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 9aea2ee6f02abb5750ed 14 83 104 105 112 95 97 110 105 109 97 116 105 111 110
; jstr dc0cff919ad2323e0364 25 83 104 105 112 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 0536b58d29de3f6ff733 14 83 104 105 112 95 114 101 99 116 97 110 103 108 101
; jstr 6da726f4c2f118769564 22 66 97 99 107 103 114 111 117 110 100 95 105 109 97 103 101 95 97 114 114 97 121
; jstr ffc5b94d217ba5faf560 20 66 97 99 107 103 114 111 117 110 100 95 97 110 105 109 97 116 105 111 110
; jstr 5bba0aeafceb51f45583 31 66 97 99 107 103 114 111 117 110 100 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr e1717ebfbf05757e5a08 20 66 97 99 107 103 114 111 117 110 100 95 114 101 99 116 97 110 103 108 101
; jstr 2dee16767110b9b92452 18 66 117 108 108 101 116 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 55298723d1349cb39661 16 66 117 108 108 101 116 95 97 110 105 109 97 116 105 111 110
; jstr 315bae39e40c399f5d7d 27 66 117 108 108 101 116 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr c8111bd8167849a597a1 16 66 117 108 108 101 116 95 114 101 99 116 97 110 103 108 101
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>; jstr 4338c130b7f6cab5cd8f 16 76 101 102 116 95 105 109 97 103 101 95 97 114 114 97 121
; jstr c55cfb0b324591dbdf51 14 76 101 102 116 95 97 110 105 109 97 116 105 111 110
; jstr ed1773bbd749bc810229 25 76 101 102 116 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 82c87f0a12f32f3bd66a 14 76 101 102 116 95 114 101 99 116 97 110 103 108 101
; jstr 21f63aacc0d9c9e74ff0 17 82 105 103 104 116 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 034b19102ff99f2cdf1f 15 82 105 103 104 116 95 97 110 105 109 97 116 105 111 110
; jstr c4c9b507a29c1c0da751 26 82 105 103 104 116 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 34f7b8a4acd1a726dda0 15 82 105 103 104 116 95 114 101 99 116 97 110 103 108 101
; jstr 9a726003deca8af11204 16 70 105 114 101 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 8cedb1f0166d2f5a476f 14 70 105 114 101 95 97 110 105 109 97 116 105 111 110
; jstr 7ce1e4351a045b0da799 25 70 105 114 101 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 70385656e5a610ed8746 14 70 105 114 101 95 114 101 99 116 97 110 103 108 101
; jstr 6d6c8e657d690a891bf5 21 83 99 111 114 101 84 69 88 84 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 708bb5d09d5652034043 19 83 99 111 114 101 84 69 88 84 95 97 110 105 109 97 116 105 111 110
; jstr 7b461f223c1dc34521a2 30 83 99 111 114 101 84 69 88 84 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 9dfbb20bf0ad771f9cb4 19 83 99 111 114 101 84 69 88 84 95 114 101 99 116 97 110 103 108 101
; jstr 3f052b41cd42efe3c1fe 20 83 99 111 114 101 78 85 77 95 105 109 97 103 101 95 97 114 114 97 121
; jstr b006066131c6ccbf04b6 18 83 99 111 114 101 78 85 77 95 97 110 105 109 97 116 105 111 110
; jstr b2ab348272fa6fe91156 29 83 99 111 114 101 78 85 77 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 8d983a38d78524843f4b 18 83 99 111 114 101 78 85 77 95 114 101 99 116 97 110 103 108 101
; jstr ac0be0a239f577c94495 15 85 70 79 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 8b869c2fe09757c08a76 13 85 70 79 95 97 110 105 109 97 116 105 111 110
; jstr a5da21fc74ec59b0c6c0 24 85 70 79 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr aa3508b2f5c1af38b801 13 85 70 79 95 114 101 99 116 97 110 103 108 101
; jstr a5add25f364d4ed89756 16 66 111 109 98 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 495aa4b5c510f18c52eb 14 66 111 109 98 95 97 110 105 109 97 116 105 111 110
; jstr 6c78062a74e1bc493a98 25 66 111 109 98 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 403c1929cd39a5be661e 14 66 111 109 98 95 114 101 99 116 97 110 103 108 101
; jstr 7bb8317b5805e819403b 17 67 111 117 110 116 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 47dd793984e33aa370e0 15 67 111 117 110 116 95 97 110 105 109 97 116 105 111 110
; jstr 05cf7513485ef29afdbb 26 67 111 117 110 116 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 7aeb2a9758a7652bfffd 15 67 111 117 110 116 95 114 101 99 116 97 110 103 108 101
; jstr 2eeb76dea10b9b338e0f 23 66 111 109 98 84 101 120 116 78 85 77 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 8247f81853da72fa8d51 21 66 111 109 98 84 101 120 116 78 85 77 95 97 110 105 109 97 116 105 111 110
; jstr 2073034b919afba24dd0 32 66 111 109 98 84 101 120 116 78 85 77 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr a419f4da84d86bdbc486 21 66 111 109 98 84 101 120 116 78 85 77 95 114 101 99 116 97 110 103 108 101
; jstr 286286c0212f5fe57c14 16 66 97 115 101 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 99d7bd373959ba4cd1dc 14 66 97 115 101 95 97 110 105 109 97 116 105 111 110
; jstr f7c680bfe5696a697f81 25 66 97 115 101 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 59529e1182a4b45b34ed 14 66 97 115 101 95 114 101 99 116 97 110 103 108 101
f_GD0SpecialAnimationResources__initFields: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    lea rax, [jlso_5a403bee77b638e6ef87]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER1_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    lea rax, [jlso_aaa4884c74bb5bf73316]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER1_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+16]
    lea rax, [jlso_450879e393464309c4d8]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER1_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+16]
    lea rax, [jlso_bf7d4533f34625db7d91]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER1_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+16]
    lea rax, [jlso_40e2910ef51cc9a9b883]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER2_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+16]
    lea rax, [jlso_59e3b730b09d9e63e9ba]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER2_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp+16]
    lea rax, [jlso_61964062c176c8b1ad36]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER2_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp+16]
    lea rax, [jlso_a08ca2d920c35d48c6de]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER2_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+16]
    lea rax, [jlso_9db50eb4eeee1f232c2c]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER3_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp+16]
    lea rax, [jlso_fc0a747eb855ecad04f3]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER3_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+16]
    lea rax, [jlso_9ec929ee090b011c283f]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER3_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp+16]
    lea rax, [jlso_47d8a2331c673378a21b]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_INVADER3_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+16]
    lea rax, [jlso_b5c57cf2d25e874b143f]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SHIP_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp+16]
    lea rax, [jlso_9aea2ee6f02abb5750ed]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SHIP_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L14:
    push qword [rbp+16]
    lea rax, [jlso_dc0cff919ad2323e0364]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SHIP_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp+16]
    lea rax, [jlso_0536b58d29de3f6ff733]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SHIP_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L16:
    push qword [rbp+16]
    lea rax, [jlso_6da726f4c2f118769564]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BACKGROUND_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp+16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    lea rax, [jlso_ffc5b94d217ba5faf560]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BACKGROUND_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp+16]
    lea rax, [jlso_5bba0aeafceb51f45583]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BACKGROUND_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L19:
    push qword [rbp+16]
    lea rax, [jlso_e1717ebfbf05757e5a08]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BACKGROUND_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp+16]
    lea rax, [jlso_2dee16767110b9b92452]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BULLET_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L21:
    push qword [rbp+16]
    lea rax, [jlso_55298723d1349cb39661]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BULLET_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L22:
    push qword [rbp+16]
    lea rax, [jlso_315bae39e40c399f5d7d]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BULLET_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp+16]
    lea rax, [jlso_c8111bd8167849a597a1]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BULLET_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
    push qword [rbp+16]
    lea rax, [jlso_4338c130b7f6cab5cd8f]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_LEFT_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L25:
    push qword [rbp+16]
    lea rax, [jlso_c55cfb0b324591dbdf51]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_LEFT_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L26:
    push qword [rbp+16]
    lea rax, [jlso_ed1773bbd749bc810229]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_LEFT_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L27:
    push qword [rbp+16]
    lea rax, [jlso_82c87f0a12f32f3bd66a]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_LEFT_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L28:
    push qword [rbp+16]
    lea rax, [jlso_21f63aacc0d9c9e74ff0]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_RIGHT_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L29:
    push qword [rbp+16]
    lea rax, [jlso_034b19102ff99f2cdf1f]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_RIGHT_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L30:
    push qword [rbp+16]
    lea rax, [jlso_c4c9b507a29c1c0da751]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_RIGHT_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L31:
    push qword [rbp+16]
    lea rax, [jlso_34f7b8a4acd1a726dda0]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_RIGHT_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp+16]
    lea rax, [jlso_9a726003deca8af11204]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_FIRE_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L33:
    push qword [rbp+16]
    lea rax, [jlso_8cedb1f0166d2f5a476f]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_FIRE_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L34:
    push qword [rbp+16]
    lea rax, [jlso_7ce1e4351a045b0da799]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_FIRE_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L35:
    push qword [rbp+16]
    lea rax, [jlso_70385656e5a610ed8746]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_FIRE_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L36:
    push qword [rbp+16]
    lea rax, [jlso_6d6c8e657d690a891bf5]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SCORETEXT_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L37:
    push qword [rbp+16]
    lea rax, [jlso_708bb5d09d5652034043]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SCORETEXT_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L38:
    push qword [rbp+16]
    lea rax, [jlso_7b461f223c1dc34521a2]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SCORETEXT_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L39:
    push qword [rbp+16]
    lea rax, [jlso_9dfbb20bf0ad771f9cb4]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SCORETEXT_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L40:
    push qword [rbp+16]
    lea rax, [jlso_3f052b41cd42efe3c1fe]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SCORENUM_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L41:
    push qword [rbp+16]
    lea rax, [jlso_b006066131c6ccbf04b6]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SCORENUM_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L42:
    push qword [rbp+16]
    lea rax, [jlso_b2ab348272fa6fe91156]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SCORENUM_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L43
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L43:
    push qword [rbp+16]
    lea rax, [jlso_8d983a38d78524843f4b]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_SCORENUM_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L44
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L44:
    push qword [rbp+16]
    lea rax, [jlso_ac0be0a239f577c94495]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_UFO_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    test rax, rax
    jz .L45
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L45:
    push qword [rbp+16]
    lea rax, [jlso_8b869c2fe09757c08a76]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_UFO_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L46:
    push qword [rbp+16]
    lea rax, [jlso_a5da21fc74ec59b0c6c0]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_UFO_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L47:
    push qword [rbp+16]
    lea rax, [jlso_aa3508b2f5c1af38b801]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_UFO_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L48
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L48:
    push qword [rbp+16]
    lea rax, [jlso_a5add25f364d4ed89756]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BOMB_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L49:
    push qword [rbp+16]
    lea rax, [jlso_495aa4b5c510f18c52eb]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BOMB_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L50
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L50:
    push qword [rbp+16]
    lea rax, [jlso_6c78062a74e1bc493a98]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BOMB_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L51:
    push qword [rbp+16]
    lea rax, [jlso_403c1929cd39a5be661e]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BOMB_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L52:
    push qword [rbp+16]
    lea rax, [jlso_7bb8317b5805e819403b]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_COUNT_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L53
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L53:
    push qword [rbp+16]
    lea rax, [jlso_47dd793984e33aa370e0]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_COUNT_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L54
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L54:
    push qword [rbp+16]
    lea rax, [jlso_05cf7513485ef29afdbb]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_COUNT_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L55
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L55:
    push qword [rbp+16]
    lea rax, [jlso_7aeb2a9758a7652bfffd]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_COUNT_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L56
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L56:
    push qword [rbp+16]
    lea rax, [jlso_2eeb76dea10b9b338e0f]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BOMBTEXTNUM_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L57
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L57:
    push qword [rbp+16]
    lea rax, [jlso_8247f81853da72fa8d51]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BOMBTEXTNUM_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L58
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L58:
    push qword [rbp+16]
    lea rax, [jlso_2073034b919afba24dd0]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L59
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L59:
    push qword [rbp+16]
    lea rax, [jlso_a419f4da84d86bdbc486]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BOMBTEXTNUM_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L60
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L60:
    push qword [rbp+16]
    lea rax, [jlso_286286c0212f5fe57c14]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BASE_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L61
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L61:
    push qword [rbp+16]
    lea rax, [jlso_99d7bd373959ba4cd1dc]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BASE_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L62
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L62:
    push qword [rbp+16]
    lea rax, [jlso_f7c680bfe5696a697f81]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BASE_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L63
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L63:
    push qword [rbp+16]
    lea rax, [jlso_59529e1182a4b45b34ed]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationResources__uset_BASE_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L64
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L64:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationResources__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0SpecialAnimationResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0SpecialAnimationResources__sget_instance ; jsig &gt;I
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationResources__init_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_AnimationBehavior__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_SpecialAnimation__init_1 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_GD0SpecialAnimationResources__initFields ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationResources__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0SpecialAnimationResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationResources
    push jsize_GD0SpecialAnimationResources
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0SpecialAnimationResources__init_0 ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1SpecialAnimationResources extends SpecialAnimation
; jfield GD1SpecialAnimationResources BACKGROUND_IMAGE_ARRAY_NAME BACKGROUND_ANIMATION_NAME BACKGROUND_PROCEDURAL_ANIMATION_NAME BACKGROUND_RECTANGLE_NAME TITLE_IMAGE_ARRAY_NAME TITLE_ANIMATION_NAME TITLE_PROCEDURAL_ANIMATION_NAME TITLE_RECTANGLE_NAME INSTRUCTION1_IMAGE_ARRAY_NAME INSTRUCTION1_ANIMATION_NAME INSTRUCTION1_PROCEDURAL_ANIMATION_NAME INSTRUCTION1_RECTANGLE_NAME INSTRUCTION2_IMAGE_ARRAY_NAME INSTRUCTION2_ANIMATION_NAME INSTRUCTION2_PROCEDURAL_ANIMATION_NAME INSTRUCTION2_RECTANGLE_NAME INSTRUCTION1B_IMAGE_ARRAY_NAME INSTRUCTION1B_ANIMATION_NAME INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME INSTRUCTION1B_RECTANGLE_NAME
; jreflect GD1SpecialAnimationResources BACKGROUND_IMAGE_ARRAY_NAME:17:String BACKGROUND_ANIMATION_NAME:17:String BACKGROUND_PROCEDURAL_ANIMATION_NAME:17:String BACKGROUND_RECTANGLE_NAME:17:String TITLE_IMAGE_ARRAY_NAME:17:String TITLE_ANIMATION_NAME:17:String TITLE_PROCEDURAL_ANIMATION_NAME:17:String TITLE_RECTANGLE_NAME:17:String INSTRUCTION1_IMAGE_ARRAY_NAME:17:String INSTRUCTION1_ANIMATION_NAME:17:String INSTRUCTION1_PROCEDURAL_ANIMATION_NAME:17:String INSTRUCTION1_RECTANGLE_NAME:17:String INSTRUCTION2_IMAGE_ARRAY_NAME:17:String INSTRUCTION2_ANIMATION_NAME:17:String INSTRUCTION2_PROCEDURAL_ANIMATION_NAME:17:String INSTRUCTION2_RECTANGLE_NAME:17:String INSTRUCTION1B_IMAGE_ARRAY_NAME:17:String INSTRUCTION1B_ANIMATION_NAME:17:String INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME:17:String INSTRUCTION1B_RECTANGLE_NAME:17:String
; jfref GD1SpecialAnimationResources BACKGROUND_IMAGE_ARRAY_NAME:String BACKGROUND_ANIMATION_NAME:String BACKGROUND_PROCEDURAL_ANIMATION_NAME:String BACKGROUND_RECTANGLE_NAME:String TITLE_IMAGE_ARRAY_NAME:String TITLE_ANIMATION_NAME:String TITLE_PROCEDURAL_ANIMATION_NAME:String TITLE_RECTANGLE_NAME:String INSTRUCTION1_IMAGE_ARRAY_NAME:String INSTRUCTION1_ANIMATION_NAME:String INSTRUCTION1_PROCEDURAL_ANIMATION_NAME:String INSTRUCTION1_RECTANGLE_NAME:String INSTRUCTION2_IMAGE_ARRAY_NAME:String INSTRUCTION2_ANIMATION_NAME:String INSTRUCTION2_PROCEDURAL_ANIMATION_NAME:String INSTRUCTION2_RECTANGLE_NAME:String INSTRUCTION1B_IMAGE_ARRAY_NAME:String INSTRUCTION1B_ANIMATION_NAME:String INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME:String INSTRUCTION1B_RECTANGLE_NAME:String
section .data
g_GD1SpecialAnimationResources__sinit: dq 0
g_GD1SpecialAnimationResources__sv_instance: dq 0
section .text
f_GD1SpecialAnimationResources__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationResources__clinit ; jsig &gt;I
    push qword [g_GD1SpecialAnimationResources__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationResources__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1SpecialAnimationResources__sv_instance]
    push rax
    push qword [rbp+16]
    call f_jr_sset ; jsig II&gt;I
    add rsp, 16
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationResources__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1SpecialAnimationResources__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1SpecialAnimationResources__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_SpecialAnimation__clinit ; jsig &gt;I
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    lea rax, [g_GD1SpecialAnimationResources__sv_instance]
    push rax
    call f_GD1SpecialAnimationResources__new_0 ; jsig &gt;I
    push rax
    call f_jr_sset ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 6da726f4c2f118769564 22 66 97 99 107 103 114 111 117 110 100 95 105 109 97 103 101 95 97 114 114 97 121
; jstr ffc5b94d217ba5faf560 20 66 97 99 107 103 114 111 117 110 100 95 97 110 105 109 97 116 105 111 110
; jstr 5bba0aeafceb51f45583 31 66 97 99 107 103 114 111 117 110 100 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr e1717ebfbf05757e5a08 20 66 97 99 107 103 114 111 117 110 100 95 114 101 99 116 97 110 103 108 101
; jstr 747a7646e9877833f817 17 84 105 116 108 101 95 105 109 97 103 101 95 97 114 114 97 121
; jstr deb7d3de59e5e9eec4b8 15 84 105 116 108 101 95 97 110 105 109 97 116 105 111 110
; jstr 978e72007f02b3d2d478 26 84 105 116 108 101 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 893311f6a795e9c0b967 15 84 105 116 108 101 95 114 101 99 116 97 110 103 108 101
; jstr d7b5dcba2fb45aee5eb7 24 73 110 115 116 114 117 99 116 105 111 110 49 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 287d5d342564898e6555 22 73 110 115 116 114 117 99 116 105 111 110 49 95 97 110 105 109 97 116 105 111 110
; jstr 2d8a3eeadda6924a373b 33 73 110 115 116 114 117 99 116 105 111 110 49 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr aa06b972f4c94250e5af 22 73 110 115 116 114 117 99 116 105 111 110 49 95 114 101 99 116 97 110 103 108 101
; jstr 2b855d9ea62d65b287d1 24 73 110 115 116 114 117 99 116 105 111 110 50 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 8c2afe1115ced6346bd4 22 73 110 115 116 114 117 99 116 105 111 110 50 95 97 110 105 109 97 116 105 111 110
; jstr dd6603691d00b25a9ec4 33 73 110 115 116 114 117 99 116 105 111 110 50 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr 0b580b95395fe29709ce 22 73 110 115 116 114 117 99 116 105 111 110 50 95 114 101 99 116 97 110 103 108 101
; jstr 46eccc57d48dee18d7b3 25 73 110 115 116 114 117 99 116 105 111 110 49 98 95 105 109 97 103 101 95 97 114 114 97 121
; jstr 3e057c78bf137dda8fc5 23 73 110 115 116 114 117 99 116 105 111 110 49 98 95 97 110 105 109 97 116 105 111 110
; jstr bc583f2beae747a90685 34 73 110 115 116 114 117 99 116 105 111 110 49 98 95 112 114 111 99 101 100 117 114 97 108 95 97 110 105 109 97 116 105 111 110
; jstr b8fabc4353cc4c40af7f 23 73 110 115 116 114 117 99 116 105 111 110 49 98 95 114 101 99 116 97 110 103 108 101
f_GD1SpecialAnimationResources__initFields: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    lea rax, [jlso_6da726f4c2f118769564]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_BACKGROUND_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    lea rax, [jlso_ffc5b94d217ba5faf560]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_BACKGROUND_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+16]
    lea rax, [jlso_5bba0aeafceb51f45583]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_BACKGROUND_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+16]
    lea rax, [jlso_e1717ebfbf05757e5a08]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_BACKGROUND_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+16]
    lea rax, [jlso_747a7646e9877833f817]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_TITLE_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+16]
    lea rax, [jlso_deb7d3de59e5e9eec4b8]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_TITLE_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp+16]
    lea rax, [jlso_978e72007f02b3d2d478]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_TITLE_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp+16]
    lea rax, [jlso_893311f6a795e9c0b967]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_TITLE_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+16]
    lea rax, [jlso_d7b5dcba2fb45aee5eb7]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION1_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp+16]
    lea rax, [jlso_287d5d342564898e6555]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION1_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+16]
    lea rax, [jlso_2d8a3eeadda6924a373b]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp+16]
    lea rax, [jlso_aa06b972f4c94250e5af]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION1_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+16]
    lea rax, [jlso_2b855d9ea62d65b287d1]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION2_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp+16]
    lea rax, [jlso_8c2afe1115ced6346bd4]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION2_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L14:
    push qword [rbp+16]
    lea rax, [jlso_dd6603691d00b25a9ec4]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp+16]
    lea rax, [jlso_0b580b95395fe29709ce]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION2_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L16:
    push qword [rbp+16]
    lea rax, [jlso_46eccc57d48dee18d7b3]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION1B_IMAGE_ARRAY_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp+16]
    lea rax, [jlso_3e057c78bf137dda8fc5]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION1B_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp+16]
    lea rax, [jlso_bc583f2beae747a90685]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L19:
    push qword [rbp+16]
    lea rax, [jlso_b8fabc4353cc4c40af7f]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationResources__uset_INSTRUCTION1B_RECTANGLE_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationResources__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1SpecialAnimationResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1SpecialAnimationResources__sget_instance ; jsig &gt;I
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationResources__init_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_AnimationBehavior__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_SpecialAnimation__init_1 ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_GD1SpecialAnimationResources__initFields ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationResources__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1SpecialAnimationResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationResources
    push jsize_GD1SpecialAnimationResources
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1SpecialAnimationResources__init_0 ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

</xsl:text>
</xsl:template>
</xsl:stylesheet>
