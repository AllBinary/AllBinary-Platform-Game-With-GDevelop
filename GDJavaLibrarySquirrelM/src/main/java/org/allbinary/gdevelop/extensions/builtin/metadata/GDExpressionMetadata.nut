/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

class GDExpressionMetadata extends ::JObject {
    static jclassname = "GDExpressionMetadata";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.metadata";
    static jinterfaces = " ";
    stringUtil = null;
    parameterFactory = null;
    returnType = null;
    fullname = null;
    description = null;
    group = null;
    smallIconFilename = null;
    extensionNamespace = null;
    isPrivate = false;
    parameterMetadataList = null;
    shown = false;
    helpPath = null;

    function initFields_GDExpressionMetadata() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.parameterFactory = ::GDParameterFactory.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.parameterMetadataList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        this.helpPath = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function jinit_GDExpressionMetadata_7(returnType, extensionNamespace, name, fullname, description, group, smallicon) {
        base.jinit_JObject_0();
        this.initFields_GDExpressionMetadata();
        this.returnType = returnType;
        this.extensionNamespace = extensionNamespace;
        this.fullname = fullname;
        this.description = description;
        this.group = group;
        this.shown = true;
        this.smallIconFilename = smallicon;
        this.isPrivate = false;
        return this;
    }
    

    function addParameter_4(type, description, optionalObjectType, parameterIsOptional) {
        local supplementaryInformation = (((this.parameterFactory.isObject_1(type) || this.parameterFactory.isBehavior_1(type))) ? ((optionalObjectType.isEmpty_0() ? this.stringUtil.EMPTY_STRING : (this.extensionNamespace + optionalObjectType))) : optionalObjectType);
        local parameterMetadata = ::GDParameterMetadata().jinit_GDParameterMetadata_5(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterMetadataList.add_1(parameterMetadata);
        return this;
    }
    

    function addCodeOnlyParameter_2(type, supplementaryInformation) {
        local parameterMetadata = ::GDParameterMetadata().jinit_GDParameterMetadata_5(type, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, true);
        this.parameterMetadataList.add_1(parameterMetadata);
        return this;
    }
    

    function setHidden_0() {
        this.shown = false;
        return this;
    }
}


