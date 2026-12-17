# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata
class_name GDParameterMetadata
extends JObject

const jinterfaces_GDParameterMetadata = " "
const jclassname_GDParameterMetadata = "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata"
var type = null
var supplementaryInformation = null
var optional = false
var description = null
var codeOnly = false
var longDescription_pGDParameterMetadata = null
var defaultValue_pGDParameterMetadata = null
var name_pGDParameterMetadata = null

func jfields_GDParameterMetadata():
    self.longDescription_pGDParameterMetadata = StringUtil.getInstance_0().EMPTY_STRING
    self.defaultValue_pGDParameterMetadata = StringUtil.getInstance_0().EMPTY_STRING
    self.name_pGDParameterMetadata = StringUtil.getInstance_0().EMPTY_STRING
    return self

func jinit_GDParameterMetadata_5(type, supplementaryInformation, optional, description, codeOnly):
    super.jinit_JObject_0()
    self.jfields_GDParameterMetadata()
    self.type = type
    self.supplementaryInformation = supplementaryInformation
    self.optional = optional
    self.description = description
    self.codeOnly = codeOnly
    return self

func setLongDescription_1(longDescription):
    self.longDescription_pGDParameterMetadata = longDescription
    return self

func setDefaultValue_1(defaultValue):
    self.defaultValue_pGDParameterMetadata = defaultValue
    return self

