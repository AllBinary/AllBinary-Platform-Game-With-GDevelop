/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.metadata;

import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
using StringTools;
using jre.lang.JavaStringMethods;

class GDExpressionMetadata {
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final parameterFactory : GDParameterFactory = GDParameterFactory.getInstance();
    public final returnType : String;
    public final fullname : String;
    public final description : String;
    public final group : String;
    public final smallIconFilename : String;
    public final extensionNamespace : String;
    public final isPrivate : Bool;
    public final parameterMetadataList : BasicArrayList = new BasicArrayListD();
    public var shown : Bool;
    public var helpPath : String = StringUtil.getInstance().EMPTY_STRING;
    public function new(returnType : String, extensionNamespace : String, name : String, fullname : String, description : String, group : String, smallicon : String) {
        this.returnType = returnType;
        this.extensionNamespace = extensionNamespace;
        this.fullname = fullname;
        this.description = description;
        this.group = group;
        this.shown = true;
        this.smallIconFilename = smallicon;
        this.isPrivate = false;
    }

    public function addParameter(type : String, description : String, optionalObjectType : String, parameterIsOptional : Bool) : GDExpressionMetadata {
        final supplementaryInformation : String = ((this.parameterFactory.isObject(type) || this.parameterFactory.isBehavior(type)) ? (((optionalObjectType.length == 0) ? this.stringUtil.EMPTY_STRING : this.extensionNamespace + optionalObjectType)) : optionalObjectType);
        final parameterMetadata : GDParameterMetadata = new GDParameterMetadata(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterMetadataList.add(parameterMetadata);
        return this;
    }

    public function addCodeOnlyParameter(type : String, supplementaryInformation : String) : GDExpressionMetadata {
        final parameterMetadata : GDParameterMetadata = new GDParameterMetadata(type, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, true);
        this.parameterMetadataList.add(parameterMetadata);
        return this;
    }

    public function setHidden() : GDExpressionMetadata {
        this.shown = false;
        return this;
    }

}

