# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata
class_name GDExpressionMetadata
extends JObject

const jinterfaces_GDExpressionMetadata = " "
const jclassname_GDExpressionMetadata = "org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata"
var stringUtil_pGDExpressionMetadata = null
var parameterFactory_pGDExpressionMetadata = null
var returnType = null
var fullname = null
var description = null
var group = null
var smallIconFilename = null
var extensionNamespace = null
var isPrivate = false
var parameterMetadataList = null
var shown = false
var helpPath = null

func jfields_GDExpressionMetadata():
    self.stringUtil_pGDExpressionMetadata = StringUtil.getInstance_0()
    self.parameterFactory_pGDExpressionMetadata = GDParameterFactory.getInstance_0()
    self.parameterMetadataList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.helpPath = StringUtil.getInstance_0().EMPTY_STRING
    return self

func jinit_GDExpressionMetadata_7(returnType, extensionNamespace, name, fullname, description, group, smallicon):
    super.jinit_JObject_0()
    self.jfields_GDExpressionMetadata()
    self.returnType = returnType
    self.extensionNamespace = extensionNamespace
    self.fullname = fullname
    self.description = description
    self.group = group
    self.shown = true
    self.smallIconFilename = smallicon
    self.isPrivate = false
    return self

func addParameter_4(type, description, optionalObjectType, parameterIsOptional):
    var supplementaryInformation = (((self.stringUtil_pGDExpressionMetadata.EMPTY_STRING if J.s_isEmpty_0(optionalObjectType) else (J.jstrs(self.extensionNamespace) + J.jstrs(optionalObjectType)))) if ((self.parameterFactory_pGDExpressionMetadata.isObject_1(type) or self.parameterFactory_pGDExpressionMetadata.isBehavior_1(type))) else optionalObjectType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var parameterMetadata = GDParameterMetadata.new().jinit_GDParameterMetadata_5(type, supplementaryInformation, parameterIsOptional, description, false)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.parameterMetadataList.add_1(parameterMetadata)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self

func addCodeOnlyParameter_2(type, supplementaryInformation):
    var parameterMetadata = GDParameterMetadata.new().jinit_GDParameterMetadata_5(type, supplementaryInformation, false, self.stringUtil_pGDExpressionMetadata.EMPTY_STRING, true)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.parameterMetadataList.add_1(parameterMetadata)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self

func setHidden_0():
    self.shown = false
    return self

