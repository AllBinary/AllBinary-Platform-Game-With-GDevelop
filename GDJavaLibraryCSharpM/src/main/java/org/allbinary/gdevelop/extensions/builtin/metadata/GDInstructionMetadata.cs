/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using CommonSeps = org.allbinary.@string.CommonSeps;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.gdevelop.extensions.builtin.metadata;

public class GDInstructionMetadata
{
    private const string _PARAM = "_PARAM";
    private const string _OF_PARAM0_ = " of _PARAM0_ ";
    private readonly GDParameterFactory parameterFactory = GDParameterFactory.getInstance();
    private readonly CommonSeps commonSeps = CommonSeps.getInstance();
    private readonly StringUtil stringUtil = StringUtil.getInstance();
    public readonly string name;
    public readonly string fullname;
    public readonly string description;
    public string sentence;
    public readonly string group;
    public readonly string icon;
    public readonly string smallIcon;
    public readonly string extensionNamespace;
    public readonly string helpPath;
    public readonly bool canHaveSubInstructions;
    public readonly bool isPrivate;
    public readonly bool objectInstruction;
    public readonly bool behaviorInstruction;
    public readonly GDExtraInformation codeExtraInformation = new GDExtraInformation();
    public readonly BasicArrayList parameterList = new BasicArrayListD();
    public bool hidden;
    public int usageComplexity = 5;
    public GDInstructionMetadata(string extensionNamespace, string name, string fullname, string description, string sentence, string group, string icon, string smallIcon)
    {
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

    public virtual GDInstructionMetadata addParameter(string type, string description, string optionalObjectType, bool parameterIsOptional)
    {
        string supplementaryInformation = ((this.parameterFactory.isObject(type) || this.parameterFactory.isBehavior(type)) ? (((optionalObjectType.Length == 0) ? this.stringUtil.EMPTY_STRING : JavaText.of(this.extensionNamespace) + JavaText.of(optionalObjectType))) : optionalObjectType);
        GDParameterMetadata parameterMetadata = new GDParameterMetadata(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterList.add(parameterMetadata);
        return this;
    }

    public virtual GDInstructionMetadata addCodeOnlyParameter(string type, string supplementaryInformation)
    {
        GDParameterMetadata parameterMetadata = new GDParameterMetadata(type, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, false);
        this.parameterList.add(parameterMetadata);
        return this;
    }

    public virtual GDInstructionMetadata useStandardRelationalOperatorParameters(string type)
    {
        this.codeExtraInformation.setManipulatedType(type);
        this.addParameter(this.parameterFactory.RELATIONAL_OPERATOR, "Sign of the test", StringUtil.getInstance().NULL_STRING, false);
        this.addParameter((type == this.parameterFactory.NUMBER ? this.parameterFactory.EXPRESSION : type), "Value to compare", StringUtil.getInstance().NULL_STRING, false);
        int operatorParamIndex = this.parameterList.size() - 2;
        int valueParamIndex = this.parameterList.size() - 1;
        if (this.objectInstruction || this.behaviorInstruction) {
            System.Text.StringBuilder stringBuilder_swtLocal1 = new System.Text.StringBuilder();
            stringBuilder_swtLocal1.append(this.sentence);
            stringBuilder_swtLocal1.append(GDInstructionMetadata._OF_PARAM0_);
            stringBuilder_swtLocal1.append(GDInstructionMetadata._PARAM);
            stringBuilder_swtLocal1.append(operatorParamIndex);
            stringBuilder_swtLocal1.append(this.commonSeps.UNDERSCORE);
            stringBuilder_swtLocal1.append(this.commonSeps.SPACE);
            stringBuilder_swtLocal1.append(GDInstructionMetadata._PARAM);
            stringBuilder_swtLocal1.append(valueParamIndex);
            stringBuilder_swtLocal1.append(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder_swtLocal1.ToString();
        } else {
            System.Text.StringBuilder stringBuilder_swtLocal0 = new System.Text.StringBuilder();
            stringBuilder_swtLocal0.append(this.sentence);
            stringBuilder_swtLocal0.append(this.commonSeps.SPACE);
            stringBuilder_swtLocal0.append(GDInstructionMetadata._PARAM);
            stringBuilder_swtLocal0.append(operatorParamIndex);
            stringBuilder_swtLocal0.append(this.commonSeps.UNDERSCORE);
            stringBuilder_swtLocal0.append(this.commonSeps.SPACE);
            stringBuilder_swtLocal0.append(GDInstructionMetadata._PARAM);
            stringBuilder_swtLocal0.append(valueParamIndex);
            stringBuilder_swtLocal0.append(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder_swtLocal0.ToString();
        }
        return this;
    }

    public virtual GDInstructionMetadata setParameterLongDescription(string longDescription)
    {
        if (this.parameterList.size() > 0) {
            GDParameterMetadata gdParameterMetadata = ((GDParameterMetadata) this.parameterList.get(this.parameterList.size() - 1));
            gdParameterMetadata.setLongDescription(longDescription);
        }
        return this;
    }

    public virtual GDInstructionMetadata setDefaultValue(string defaultValue)
    {
        if (this.parameterList.size() > 0) {
            GDParameterMetadata gdParameterMetadata = ((GDParameterMetadata) this.parameterList.get(this.parameterList.size() - 1));
            gdParameterMetadata.setDefaultValue(defaultValue);
        }
        return this;
    }

    public virtual GDInstructionMetadata setHidden()
    {
        this.hidden = true;
        return this;
    }

    public virtual GDInstructionMetadata useStandardOperatorParameters(string type)
    {
        this.codeExtraInformation.setManipulatedType(type);
        this.addParameter(this.parameterFactory.OPERATOR, "Modification's sign", StringUtil.getInstance().NULL_STRING, false);
        this.addParameter((type == this.parameterFactory.NUMBER ? this.parameterFactory.EXPRESSION : type), "Value", StringUtil.getInstance().NULL_STRING, false);
        int operatorParamIndex = this.parameterList.size() - 2;
        int valueParamIndex = this.parameterList.size() - 1;
        if (this.objectInstruction || this.behaviorInstruction) {
            System.Text.StringBuilder stringBuilder_swtLocal3 = new System.Text.StringBuilder();
            stringBuilder_swtLocal3.Append("Change ");
            stringBuilder_swtLocal3.append(this.sentence);
            stringBuilder_swtLocal3.Append(" of _PARAM0_: ");
            stringBuilder_swtLocal3.append(GDInstructionMetadata._PARAM);
            stringBuilder_swtLocal3.append(operatorParamIndex);
            stringBuilder_swtLocal3.append(this.commonSeps.UNDERSCORE);
            stringBuilder_swtLocal3.append(this.commonSeps.SPACE);
            stringBuilder_swtLocal3.append(GDInstructionMetadata._PARAM);
            stringBuilder_swtLocal3.append(valueParamIndex);
            stringBuilder_swtLocal3.append(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder_swtLocal3.ToString();
        } else {
            System.Text.StringBuilder stringBuilder_swtLocal2 = new System.Text.StringBuilder();
            stringBuilder_swtLocal2.Append("Change ");
            stringBuilder_swtLocal2.append(this.sentence);
            stringBuilder_swtLocal2.Append(": ");
            stringBuilder_swtLocal2.append(GDInstructionMetadata._PARAM);
            stringBuilder_swtLocal2.append(operatorParamIndex);
            stringBuilder_swtLocal2.append(this.commonSeps.UNDERSCORE);
            stringBuilder_swtLocal2.append(this.commonSeps.SPACE);
            stringBuilder_swtLocal2.append(GDInstructionMetadata._PARAM);
            stringBuilder_swtLocal2.append(valueParamIndex);
            stringBuilder_swtLocal2.append(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder_swtLocal2.ToString();
        }
        return this;
    }

    public virtual GDInstructionMetadata markAsSimple()
    {
        this.usageComplexity = 2;
        return this;
    }

    public virtual GDInstructionMetadata markAsAdvanced()
    {
        this.usageComplexity = 7;
        return this;
    }

    public virtual GDInstructionMetadata markAsComplex()
    {
        this.usageComplexity = 9;
        return this;
    }

}

