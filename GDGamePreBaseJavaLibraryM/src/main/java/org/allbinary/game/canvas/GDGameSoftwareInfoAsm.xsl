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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSoftwareInfo</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDGameSoftwareInfo extends Object
section .data
g_GDGameSoftwareInfo__sinit: dq 0
g_GDGameSoftwareInfo__sv_USES_RIGHT_MOUSE_BUTTON: dq 0
section .text
f_GDGameSoftwareInfo__sget_USES_RIGHT_MOUSE_BUTTON: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GDGameSoftwareInfo__clinit ; jsig &gt;I
    mov rax, [g_GDGameSoftwareInfo__sv_USES_RIGHT_MOUSE_BUTTON]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameSoftwareInfo__sset_USES_RIGHT_MOUSE_BUTTON: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GDGameSoftwareInfo__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDGameSoftwareInfo__sv_USES_RIGHT_MOUSE_BUTTON], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION: dq 0
section .text
f_GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GDGameSoftwareInfo__clinit ; jsig &gt;I
    push qword [g_GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameSoftwareInfo__sset_TEMP_HACK_CLIENT_INFORMATION: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GDGameSoftwareInfo__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION]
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
section .data
g_GDGameSoftwareInfo__sv_SINGLETON: dq 0
section .text
f_GDGameSoftwareInfo__sget_SINGLETON: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GDGameSoftwareInfo__clinit ; jsig &gt;I
    push qword [g_GDGameSoftwareInfo__sv_SINGLETON]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameSoftwareInfo__sset_SINGLETON: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GDGameSoftwareInfo__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameSoftwareInfo__sv_SINGLETON]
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
; jstr 392d3c7bf2c433be4ec3 23 99 111 109 46 122 97 116 46 105 110 118 97 100 101 114 115 46 71 68 71 97 109 101
; jstr 55fc176b66736b669aa1 5 49 46 50 46 48
; jstr e1facf6f70446480591a 8 105 110 118 97 100 101 114 115
f_GDGameSoftwareInfo__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGameSoftwareInfo__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameSoftwareInfo__sinit], 1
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
    mov qword [g_GDGameSoftwareInfo__sv_USES_RIGHT_MOUSE_BUTTON], 0
    lea rax, [g_GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION]
    push rax
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NULL_OBJECT ; jsig I&gt;I
    add rsp, 8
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
    lea rax, [g_GDGameSoftwareInfo__sv_SINGLETON]
    push rax
    lea rax, [jlso_392d3c7bf2c433be4ec3]
    shr rax, 3
    push rax
    lea rax, [jlso_55fc176b66736b669aa1]
    shr rax, 3
    push rax
    lea rax, [jlso_e1facf6f70446480591a]
    shr rax, 3
    push rax
    call f_SoftwareInformation__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_sset ; jsig II&gt;I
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
f_GDGameSoftwareInfo__initFields: ; jsig I&gt;I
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
f_GDGameSoftwareInfo__init_0: ; jsig I&gt;I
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
    call f_GDGameSoftwareInfo__initFields ; jsig I&gt;I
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
f_GDGameSoftwareInfo__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameSoftwareInfo__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GDGameSoftwareInfo
    push jsize_GDGameSoftwareInfo
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDGameSoftwareInfo__init_0 ; jsig I&gt;I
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
f_GDGameSoftwareInfo__s_setTempClientInformation_1__pO: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameSoftwareInfo__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDGameSoftwareInfo__sset_TEMP_HACK_CLIENT_INFORMATION ; jsig I&gt;I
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
f_GDGameSoftwareInfo__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GDGameSoftwareInfo__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GDGameSoftwareInfo__sget_SINGLETON ; jsig &gt;I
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
