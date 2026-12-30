-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.layer.resources
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AppShaderResources

def jfields (this : JV) : JM JV := do
    JR.setField this "LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER" (JV.str "like2_fixed_pipeline_lighting_vertex_shader_glsl")
    JR.setField this "LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER" (JV.str "like2_fixed_pipeline_lighting_fragment_shader_glsl")
    JR.setField this "VERTEX_ARRAY" (<- JR.arrayOf "L" #[(<- JR.getField this "LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER")])
    JR.setField this "FRAGMENT_ARRAY" (<- JR.arrayOf "L" #[(<- JR.getField this "LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AppShaderResources" "instance" (<- JR.new "AppShaderResources" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AppShaderResources" "instance")


def m_getVertexShader_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_shaderIndex : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.aget (<- JR.getField this "VERTEX_ARRAY") l_shaderIndex)


def m_getFragmentShader_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_shaderIndex : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.aget (<- JR.getField this "FRAGMENT_ARRAY") l_shaderIndex)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AppShaderResources",
    javaName := "org.allbinary.game.gd.layer.resources.AppShaderResources",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER", JV.null), ("LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER", JV.null), ("VERTEX_ARRAY", JV.null), ("FRAGMENT_ARRAY", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getVertexShader_1", #["int"], false, m_getVertexShader_1), 
        ("getFragmentShader_1", #["int"], false, m_getFragmentShader_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AppShaderResources


