/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.metadata;

import org.allbinary.gdevelop.extensions.GDPlatformExtension;
import org.allbinary.gdevelop.project.GDProjectBehavior;
import org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData;
import org.allbinary.string.CommonSeps;
import org.allbinary.util.ABHashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
using StringTools;
using jre.lang.JavaStringMethods;

class GDBehaviorMetadata {
    private static final RETURN_ : String = "Return ";
    private static final COMPARE_ : String = "Compare ";
    private final commonSeps : CommonSeps = CommonSeps.getInstance();
    private final parameterFactory : GDParameterFactory = GDParameterFactory.getInstance();
    public final extensionNamespace : String;
    public final aname : String;
    public final fullname : String;
    public final defaultName : String;
    public final description : String;
    public final group : String;
    public final icon24x24 : String;
    public final className : String;
    public final behavior : GDProjectBehavior;
    public final behaviorsSharedData : GDProjectBehaviorsSharedData;
    public final conditionInstructionMetadataList : BasicArrayList = new BasicArrayListD();
    public final actionInstructionMetadataList : BasicArrayList = new BasicArrayListD();
    private final nameToConditionInstructionMetadataMap : ABHashMap<String, GDInstructionMetadata> = new ABHashMap<String, GDInstructionMetadata>();
    private final nameToActionInstructionMetadataMap : ABHashMap<String, GDInstructionMetadata> = new ABHashMap<String, GDInstructionMetadata>();
    private final nameToExpressionMetadataMap : ABHashMap<String, GDExpressionMetadata> = new ABHashMap<String, GDExpressionMetadata>();
    private final nameToStrExpressionMetadataMap : ABHashMap<String, GDExpressionMetadata> = new ABHashMap<String, GDExpressionMetadata>();
    public function new(extensionNamespace : String, name : String, fullname : String, defaultName : String, description : String, group : String, icon24x24 : String, className : String, behavior : GDProjectBehavior, behaviorsSharedData : GDProjectBehaviorsSharedData) {
        this.extensionNamespace = extensionNamespace;
        this.aname = name;
        this.fullname = fullname;
        this.defaultName = defaultName;
        this.description = description;
        this.group = group;
        this.icon24x24 = icon24x24;
        this.className = className;
        this.behavior = behavior;
        this.behaviorsSharedData = behaviorsSharedData;
    }

    public function addCondition(name : String, fullname : String, description : String, sentence : String, group : String, icon : String, smallicon : String) : GDInstructionMetadata {
        final nameWithNamespace : String = ((this.extensionNamespace.length == 0) ? name : this.extensionNamespace + name);
        final instructionMetadata : GDInstructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.conditionInstructionMetadataList.add(instructionMetadata);
        return instructionMetadata;
    }

    public function addAction(name : String, fullname : String, description : String, sentence : String, group : String, icon : String, smallicon : String) : GDInstructionMetadata {
        final nameWithNamespace : String = ((this.extensionNamespace.length == 0) ? name : this.extensionNamespace + name);
        final instructionMetadata : GDInstructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.actionInstructionMetadataList.add(instructionMetadata);
        return instructionMetadata;
    }

    public function addScopedCondition(name : String, fullname : String, description : String, sentence : String, group : String, icon : String, smallicon : String) : GDInstructionMetadata {
        final nameWithNamespace : String = Std.string(new jre.lang.StringBuilder().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name));
        final instructionMetadata : GDInstructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToConditionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata);
        return instructionMetadata;
    }

    public function addScopedAction(name : String, fullname : String, description : String, sentence : String, group : String, icon : String, smallicon : String) : GDInstructionMetadata {
        final nameWithNamespace : String = Std.string(new jre.lang.StringBuilder().append(this.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name));
        final instructionMetadata : GDInstructionMetadata = new GDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        this.nameToActionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata);
        return instructionMetadata;
    }

    public function addExpression(name : String, fullname : String, description : String, group : String, smallicon : String) : GDExpressionMetadata {
        final expressionMetadata : GDExpressionMetadata = new GDExpressionMetadata(this.parameterFactory.NUMBER, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToExpressionMetadataMap.put(name, expressionMetadata);
        return expressionMetadata;
    }

    public function addStrExpression(name : String, fullname : String, description : String, group : String, smallicon : String) : GDExpressionMetadata {
        final expressionMetadata : GDExpressionMetadata = new GDExpressionMetadata(this.parameterFactory.STRING, this.extensionNamespace, name, fullname, description, group, smallicon);
        this.nameToStrExpressionMetadataMap.put(name, expressionMetadata);
        return expressionMetadata;
    }

    public function addExpressionAndConditionAndAction(type : String, name : String, fullname : String, descriptionSubject : String, sentenceName : String, group : String, icon : String) : GDMultipleInstructionMetadata {
        final expression : GDExpressionMetadata = ((type == this.parameterFactory.NUMBER) ? this.addExpression(name, fullname, Std.string(new jre.lang.StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD)), group, icon) : this.addStrExpression(name, fullname, Std.string(new jre.lang.StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(this.commonSeps.PERIOD)), group, icon));
        final conditionInstructionMetadata : GDInstructionMetadata = this.addScopedCondition(name, fullname, Std.string(new jre.lang.StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD)), sentenceName, group, icon, icon);
        final actionInstructionMetadata : GDInstructionMetadata = this.addScopedAction("Set" + name, fullname, Std.string(new jre.lang.StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(this.commonSeps.PERIOD)), sentenceName, group, icon, icon);
        return new GDMultipleInstructionMetadata(expression, conditionInstructionMetadata, actionInstructionMetadata);
    }

    private function getName() : String {
        return this.behavior.type;
    }

}

