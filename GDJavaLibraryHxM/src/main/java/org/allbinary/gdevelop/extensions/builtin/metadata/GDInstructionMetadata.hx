/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.metadata;

import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
using StringTools;
using jre.lang.JavaStringMethods;

class GDInstructionMetadata {
    private static final _PARAM : String = "_PARAM";
    private static final _OF_PARAM0_ : String = " of _PARAM0_ ";
    private final parameterFactory : GDParameterFactory = GDParameterFactory.getInstance();
    private final commonSeps : CommonSeps = CommonSeps.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    public final name : String;
    public final fullname : String;
    public final description : String;
    public var sentence : String;
    public final group : String;
    public final icon : String;
    public final smallIcon : String;
    public final extensionNamespace : String;
    public final helpPath : String;
    public final canHaveSubInstructions : Bool;
    public final isPrivate : Bool;
    public final objectInstruction : Bool;
    public final behaviorInstruction : Bool;
    public final codeExtraInformation : GDExtraInformation = new GDExtraInformation();
    public final parameterList : BasicArrayList = new BasicArrayListD();
    public var hidden : Bool;
    public var usageComplexity : Int = 5;
    public function new(extensionNamespace : String, name : String, fullname : String, description : String, sentence : String, group : String, icon : String, smallIcon : String) {
        this.extensionNamespace = extensionNamespace;
        this.name = name;
        this.fullname = fullname;
        this.description = description;
        this.sentence = sentence;
        this.group = group;
        this.icon = icon;
        this.smallIcon = smallIcon;
        this.helpPath = this.stringUtil.EMPTY_STRING;
        this.canHaveSubInstructions = false;
        this.hidden = false;
        this.isPrivate = false;
        this.objectInstruction = false;
        this.behaviorInstruction = false;
    }

    public function addParameter(type : String, description : String, optionalObjectType : String, parameterIsOptional : Bool) : GDInstructionMetadata {
        final supplementaryInformation : String = ((this.parameterFactory.isObject(type) || this.parameterFactory.isBehavior(type)) ? (((optionalObjectType.length == 0) ? this.stringUtil.EMPTY_STRING : this.extensionNamespace + optionalObjectType)) : optionalObjectType);
        final parameterMetadata : GDParameterMetadata = new GDParameterMetadata(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterList.add(parameterMetadata);
        return this;
    }

    public function addCodeOnlyParameter(type : String, supplementaryInformation : String) : GDInstructionMetadata {
        final parameterMetadata : GDParameterMetadata = new GDParameterMetadata(type, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, false);
        this.parameterList.add(parameterMetadata);
        return this;
    }

    public function useStandardRelationalOperatorParameters(type : String) : GDInstructionMetadata {
        this.codeExtraInformation.setManipulatedType(type);
        this.addParameter(this.parameterFactory.RELATIONAL_OPERATOR, "Sign of the test", StringUtil.getInstance().NULL_STRING, false);
        this.addParameter((type == this.parameterFactory.NUMBER ? this.parameterFactory.EXPRESSION : type), "Value to compare", StringUtil.getInstance().NULL_STRING, false);
        final operatorParamIndex : Int = this.parameterList.size() - 2;
        final valueParamIndex : Int = this.parameterList.size() - 1;
        if (this.objectInstruction || this.behaviorInstruction) {
            final stringBuilder : jre.lang.StringBuilder = new jre.lang.StringBuilder();
            stringBuilder.append(this.sentence);
            stringBuilder.append(GDInstructionMetadata._OF_PARAM0_);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = Std.string(stringBuilder);
        } else {
            final stringBuilder : jre.lang.StringBuilder = new jre.lang.StringBuilder();
            stringBuilder.append(this.sentence);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = Std.string(stringBuilder);
        }
        return this;
    }

    public function setParameterLongDescription(longDescription : String) : GDInstructionMetadata {
        if (this.parameterList.size() > 0) {
            final gdParameterMetadata : GDParameterMetadata = (cast this.parameterList.get(this.parameterList.size() - 1) : GDParameterMetadata);
            gdParameterMetadata.setLongDescription(longDescription);
        }
        return this;
    }

    public function setDefaultValue(defaultValue : String) : GDInstructionMetadata {
        if (this.parameterList.size() > 0) {
            final gdParameterMetadata : GDParameterMetadata = (cast this.parameterList.get(this.parameterList.size() - 1) : GDParameterMetadata);
            gdParameterMetadata.setDefaultValue(defaultValue);
        }
        return this;
    }

    public function setHidden() : GDInstructionMetadata {
        this.hidden = true;
        return this;
    }

    public function useStandardOperatorParameters(type : String) : GDInstructionMetadata {
        this.codeExtraInformation.setManipulatedType(type);
        this.addParameter(this.parameterFactory.OPERATOR, "Modification's sign", StringUtil.getInstance().NULL_STRING, false);
        this.addParameter((type == this.parameterFactory.NUMBER ? this.parameterFactory.EXPRESSION : type), "Value", StringUtil.getInstance().NULL_STRING, false);
        final operatorParamIndex : Int = this.parameterList.size() - 2;
        final valueParamIndex : Int = this.parameterList.size() - 1;
        if (this.objectInstruction || this.behaviorInstruction) {
            final stringBuilder : jre.lang.StringBuilder = new jre.lang.StringBuilder();
            stringBuilder.append("Change ");
            stringBuilder.append(this.sentence);
            stringBuilder.append(" of _PARAM0_: ");
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = Std.string(stringBuilder);
        } else {
            final stringBuilder : jre.lang.StringBuilder = new jre.lang.StringBuilder();
            stringBuilder.append("Change ");
            stringBuilder.append(this.sentence);
            stringBuilder.append(": ");
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = Std.string(stringBuilder);
        }
        return this;
    }

    public function markAsSimple() : GDInstructionMetadata {
        this.usageComplexity = 2;
        return this;
    }

    public function markAsAdvanced() : GDInstructionMetadata {
        this.usageComplexity = 7;
        return this;
    }

    public function markAsComplex() : GDInstructionMetadata {
        this.usageComplexity = 9;
        return this;
    }

}

