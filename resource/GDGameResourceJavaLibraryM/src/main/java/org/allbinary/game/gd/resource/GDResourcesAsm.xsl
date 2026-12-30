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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>; Generated Code Do Not Modify
; jpackage org.allbinary.game.gd.resource

; jclass GDResources extends Object
; jfield GDResources currentLayoutRequiredTotal BLANK BASE LEFT RIGHT FIRE BG_2 SPACESTATION_002 BALACTIC_BACKGROUND_H_01_VH PLAYER_18_25_SPACE_SHIPS_46 LASER BOMB A18_25_SPACE_SHIPS_05 A18_25_SPACE_SHIPS_29 A18_25_SPACE_SHIPS_44 resourceStringArray
; jreflect GDResources currentLayoutRequiredTotal:1:int BLANK:17:String BASE:17:String LEFT:17:String RIGHT:17:String FIRE:17:String BG_2:17:String SPACESTATION_002:17:String BALACTIC_BACKGROUND_H_01_VH:17:String PLAYER_18_25_SPACE_SHIPS_46:17:String LASER:17:String BOMB:17:String A18_25_SPACE_SHIPS_05:17:String A18_25_SPACE_SHIPS_29:17:String A18_25_SPACE_SHIPS_44:17:String resourceStringArray:17:String[]
; jprim GDResources currentLayoutRequiredTotal
; jfref GDResources BLANK:String BASE:String LEFT:String RIGHT:String FIRE:String BG_2:String SPACESTATION_002:String BALACTIC_BACKGROUND_H_01_VH:String PLAYER_18_25_SPACE_SHIPS_46:String LASER:String BOMB:String A18_25_SPACE_SHIPS_05:String A18_25_SPACE_SHIPS_29:String A18_25_SPACE_SHIPS_44:String resourceStringArray:String[]
section .data
g_GDResources__sinit: dq 0
g_GDResources__sv_instance: dq 0
section .text
f_GDResources__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GDResources__clinit ; jsig &gt;I
    push qword [g_GDResources__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDResources__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GDResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDResources__sv_instance]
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
f_GDResources__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDResources__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDResources__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_Object__clinit ; jsig &gt;I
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
    lea rax, [g_GDResources__sv_instance]
    push rax
    call f_GDResources__new_0 ; jsig &gt;I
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
; jstr 1ed198c984e61d66e27e 9 98 108 97 110 107 46 112 110 103
; jstr 26624be1763bb5809ab7 8 98 97 115 101 46 112 110 103
; jstr d4578e1642e9be335b60 8 108 101 102 116 46 112 110 103
; jstr a3ad16e5fe09a25d5e5c 9 114 105 103 104 116 46 112 110 103
; jstr fd93c3475401fac34cdd 8 102 105 114 101 46 112 110 103
; jstr 3a4e4fee1c3b4f8dc275 8 98 103 95 50 46 112 110 103
; jstr edeb378b33b74b425c32 20 115 112 97 99 101 115 116 97 116 105 111 110 95 48 48 50 46 112 110 103
; jstr 29c734857fdda0a9c606 31 98 97 108 97 99 116 105 99 95 98 97 99 107 103 114 111 117 110 100 95 104 95 48 49 95 118 104 46 112 110 103
; jstr a42377574095bb2f15fb 31 112 108 97 121 101 114 95 49 56 95 50 53 95 115 112 97 99 101 95 115 104 105 112 115 95 52 54 46 112 110 103
; jstr 2b2dfe04e3fddaf1fbe8 9 108 97 115 101 114 46 112 110 103
; jstr b04c7fbc896ab02f9beb 8 98 111 109 98 46 112 110 103
; jstr 358b0012f92baacbe9d1 25 97 49 56 95 50 53 95 115 112 97 99 101 95 115 104 105 112 115 95 48 53 46 112 110 103
; jstr 4150ac7537ee4ee95b81 25 97 49 56 95 50 53 95 115 112 97 99 101 95 115 104 105 112 115 95 50 57 46 112 110 103
; jstr 4b02307039f1f2284511 25 97 49 56 95 50 53 95 115 112 97 99 101 95 115 104 105 112 115 95 52 52 46 112 110 103
f_GDResources__initFields: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    lea rax, [jlso_1ed198c984e61d66e27e]
    shr rax, 3
    push rax
    call f_GDResources__uset_BLANK ; jsig II&gt;I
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
    lea rax, [jlso_26624be1763bb5809ab7]
    shr rax, 3
    push rax
    call f_GDResources__uset_BASE ; jsig II&gt;I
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
    lea rax, [jlso_d4578e1642e9be335b60]
    shr rax, 3
    push rax
    call f_GDResources__uset_LEFT ; jsig II&gt;I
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
    lea rax, [jlso_a3ad16e5fe09a25d5e5c]
    shr rax, 3
    push rax
    call f_GDResources__uset_RIGHT ; jsig II&gt;I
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
    lea rax, [jlso_fd93c3475401fac34cdd]
    shr rax, 3
    push rax
    call f_GDResources__uset_FIRE ; jsig II&gt;I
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
    lea rax, [jlso_3a4e4fee1c3b4f8dc275]
    shr rax, 3
    push rax
    call f_GDResources__uset_BG_2 ; jsig II&gt;I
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
    lea rax, [jlso_edeb378b33b74b425c32]
    shr rax, 3
    push rax
    call f_GDResources__uset_SPACESTATION_002 ; jsig II&gt;I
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
    lea rax, [jlso_29c734857fdda0a9c606]
    shr rax, 3
    push rax
    call f_GDResources__uset_BALACTIC_BACKGROUND_H_01_VH ; jsig II&gt;I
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
    lea rax, [jlso_a42377574095bb2f15fb]
    shr rax, 3
    push rax
    call f_GDResources__uset_PLAYER_18_25_SPACE_SHIPS_46 ; jsig II&gt;I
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
    lea rax, [jlso_2b2dfe04e3fddaf1fbe8]
    shr rax, 3
    push rax
    call f_GDResources__uset_LASER ; jsig II&gt;I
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
    lea rax, [jlso_b04c7fbc896ab02f9beb]
    shr rax, 3
    push rax
    call f_GDResources__uset_BOMB ; jsig II&gt;I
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
    lea rax, [jlso_358b0012f92baacbe9d1]
    shr rax, 3
    push rax
    call f_GDResources__uset_A18_25_SPACE_SHIPS_05 ; jsig II&gt;I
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
    lea rax, [jlso_4150ac7537ee4ee95b81]
    shr rax, 3
    push rax
    call f_GDResources__uset_A18_25_SPACE_SHIPS_29 ; jsig II&gt;I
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
    lea rax, [jlso_4b02307039f1f2284511]
    shr rax, 3
    push rax
    call f_GDResources__uset_A18_25_SPACE_SHIPS_44 ; jsig II&gt;I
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
    push 14
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-16]
    push 0
    push qword [rbp+16]
    call f_GDResources__uget_BLANK ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 1
    push qword [rbp+16]
    call f_GDResources__uget_BASE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 2
    push qword [rbp+16]
    call f_GDResources__uget_LEFT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 3
    push qword [rbp+16]
    call f_GDResources__uget_RIGHT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 4
    push qword [rbp+16]
    call f_GDResources__uget_FIRE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 5
    push qword [rbp+16]
    call f_GDResources__uget_BG_2 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 6
    push qword [rbp+16]
    call f_GDResources__uget_SPACESTATION_002 ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 7
    push qword [rbp+16]
    call f_GDResources__uget_BALACTIC_BACKGROUND_H_01_VH ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 8
    push qword [rbp+16]
    call f_GDResources__uget_PLAYER_18_25_SPACE_SHIPS_46 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 9
    push qword [rbp+16]
    call f_GDResources__uget_LASER ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 10
    push qword [rbp+16]
    call f_GDResources__uget_BOMB ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 11
    push qword [rbp+16]
    call f_GDResources__uget_A18_25_SPACE_SHIPS_05 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 12
    push qword [rbp+16]
    call f_GDResources__uget_A18_25_SPACE_SHIPS_29 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 13
    push qword [rbp+16]
    call f_GDResources__uget_A18_25_SPACE_SHIPS_44 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-16]
    push rax
    call f_GDResources__uset_resourceStringArray ; jsig II&gt;I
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
f_GDResources__init_0: ; jsig I&gt;I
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
    call f_Object__init_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GDResources__initFields ; jsig I&gt;I
    add rsp, 8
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
f_GDResources__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GDResources
    push jsize_GDResources
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDResources__init_0 ; jsig I&gt;I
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
f_GDResources__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GDResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GDResources__sget_instance ; jsig &gt;I
    push rax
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
