# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDParameterFactory/jm_getInstance [& args] (JR/call jfile "./GDParameterFactory" "jm_getInstance" args))
(defn- GDParameterMetadata/jnew_5 [& args] (JR/call jfile "./GDParameterMetadata" "jnew_5" args))

# Java class GDExpressionMetadata
(var jproto nil)
(var jnew_7 nil)
(var jm_addParameter nil)
(var jm_addCodeOnlyParameter nil)
(var jm_setHidden nil)

    
(set jnew_7 (fn jnew_7 [_returnType _extensionNamespace _name _fullname _description _group _smallicon]
    (var this (JR/constructorTable @{:jclass "GDExpressionMetadata" :jname "org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata" :f_stringUtil nil :f_parameterFactory nil :f_returnType nil :f_fullname nil :f_description nil :f_group nil :f_smallIconFilename nil :f_extensionNamespace nil :f_isPrivate false :f_parameterMetadataList nil :f_shown false :f_helpPath nil} jproto))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_parameterFactory (GDParameterFactory/jm_getInstance))
    
    
    
    
    
    
    
    (put this :f_parameterMetadataList (BasicArrayListD/jnew_0))
    
    (put this :f_helpPath ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (set (this :f_returnType) _returnType)
        (set (this :f_extensionNamespace) _extensionNamespace)
        (set (this :f_fullname) _fullname)
        (set (this :f_description) _description)
        (set (this :f_group) _group)
        (set (this :f_shown) true)
        (set (this :f_smallIconFilename) _smallicon)
        (set (this :f_isPrivate) false)
    this))
    
(set jm_addParameter (fn jm_addParameter [this _type _description _optionalObjectType _parameterIsOptional]
        (var _supplementaryInformation (if (or (JR/invoke (this :f_parameterFactory) :jm_isObject _type) (JR/invoke (this :f_parameterFactory) :jm_isBehavior _type)) (if (= _optionalObjectType "") ((this :f_stringUtil) :f_EMPTY_STRING) (string (this :f_extensionNamespace) _optionalObjectType)) _optionalObjectType))
        (var _parameterMetadata (GDParameterMetadata/jnew_5 _type _supplementaryInformation _parameterIsOptional _description false))
        (JR/invoke (this :f_parameterMetadataList) :jm_add _parameterMetadata)
        this))
    
(set jm_addCodeOnlyParameter (fn jm_addCodeOnlyParameter [this _type _supplementaryInformation]
        (var _parameterMetadata (GDParameterMetadata/jnew_5 _type _supplementaryInformation false ((this :f_stringUtil) :f_EMPTY_STRING) true))
        (JR/invoke (this :f_parameterMetadataList) :jm_add _parameterMetadata)
        this))
    
(set jm_setHidden (fn jm_setHidden [this]
        (set (this :f_shown) false)
        this))

(set jproto @{:java-type "GDExpressionMetadata" :java-interfaces [] :jm_addParameter jm_addParameter :types_jm_addParameter_4 ["Any" "String" "String" "String" "BOOLEAN" ]  :jm_addParameter_4 jm_addParameter :jm_addCodeOnlyParameter jm_addCodeOnlyParameter :types_jm_addCodeOnlyParameter_2 ["Any" "String" "String" ]  :jm_addCodeOnlyParameter_2 jm_addCodeOnlyParameter :jm_setHidden jm_setHidden :jm_setHidden_0 jm_setHidden})


