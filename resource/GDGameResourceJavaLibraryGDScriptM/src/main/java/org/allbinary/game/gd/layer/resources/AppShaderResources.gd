# Generated Code Do Not Modify
# package org.allbinary.game.gd.layer.resources
class_name AppShaderResources
extends JObject

const jinterfaces_AppShaderResources = " "
const jclassname_AppShaderResources = "org.allbinary.game.gd.layer.resources.AppShaderResources"
var LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl"
var LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl"
var VERTEX_ARRAY_pAppShaderResources = null
var FRAGMENT_ARRAY_pAppShaderResources = null
static var instance = null
static func jget_instance():
    jclinit_AppShaderResources()
    return instance
static func jset_instance(value):
    jclinit_AppShaderResources()
    instance = value
    return value

static var jclinitstate_AppShaderResources = false
static func jclinit_AppShaderResources():
    if jclinitstate_AppShaderResources:
        return
    jclinitstate_AppShaderResources = true
    instance = AppShaderResources.new().jinit_AppShaderResources_0()

func jfields_AppShaderResources():
    self.VERTEX_ARRAY_pAppShaderResources = [self.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER]
    self.FRAGMENT_ARRAY_pAppShaderResources = [self.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER]
    return self

func jinit_AppShaderResources_0():
    jclinit_AppShaderResources()
    super.jinit_JObject_0()
    self.jfields_AppShaderResources()
    return self

static func getInstance_0():
    jclinit_AppShaderResources()
    return AppShaderResources.instance

func getVertexShader_1(shaderIndex):
    return self.VERTEX_ARRAY_pAppShaderResources[shaderIndex]

func getFragmentShader_1(shaderIndex):
    return self.FRAGMENT_ARRAY_pAppShaderResources[shaderIndex]

