;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(ns GDExpressionMetadata)

(JR/register 'GDExpressionMetadata nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :parameterFactory nil)
  (JR/fdefault this :returnType nil)
  (JR/fdefault this :fullname nil)
  (JR/fdefault this :description nil)
  (JR/fdefault this :group nil)
  (JR/fdefault this :smallIconFilename nil)
  (JR/fdefault this :extensionNamespace nil)
  (JR/fdefault this :isPrivate false)
  (JR/fdefault this :parameterMetadataList nil)
  (JR/fdefault this :shown false)
  (JR/fdefault this :helpPath nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :parameterFactory (JR/scall 'GDParameterFactory :jm_getInstance_0))
    (JR/fset this :parameterMetadataList (BasicArrayListD/jnew_0))
    (JR/fset this :helpPath (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
  this)

    
(defn jinit_7 [this p_returnType p_extensionNamespace p_name p_fullname p_description p_group p_smallicon]
  (let [ l_returnType p_returnType l_extensionNamespace p_extensionNamespace l_name p_name l_fullname p_fullname l_description p_description l_group p_group l_smallicon p_smallicon]
    nil (jinitfields this)
        (JR/fset this :returnType l_returnType)
        (JR/fset this :extensionNamespace l_extensionNamespace)
        (JR/fset this :fullname l_fullname)
        (JR/fset this :description l_description)
        (JR/fset this :group l_group)
        (JR/fset this :shown true)
        (JR/fset this :smallIconFilename l_smallicon)
        (JR/fset this :isPrivate false))
  this)

(defn jnew_7 [p_returnType p_extensionNamespace p_name p_fullname p_description p_group p_smallicon ]
  (let [o (JR/alloc 'GDExpressionMetadata)] (jinit_7 o p_returnType p_extensionNamespace p_name p_fullname p_description p_group p_smallicon) o))

    
(defn jm_addParameter_4 [this p_type p_description p_optionalObjectType p_parameterIsOptional]
  (let [ l_type p_type l_description p_description l_optionalObjectType p_optionalObjectType l_parameterIsOptional p_parameterIsOptional l_supplementaryInformation (volatile! nil) l_parameterMetadata (volatile! nil)]
        (vreset! l_supplementaryInformation (if (or (JR/invoke (JR/fget this :parameterFactory) :jm_isObject_1 l_type) (JR/invoke (JR/fget this :parameterFactory) :jm_isBehavior_1 l_type)) (if (JR/invoke l_optionalObjectType :jm_isEmpty_0) (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING) (str (JR/s (JR/fget this :extensionNamespace)) (JR/s l_optionalObjectType))) l_optionalObjectType))
        (vreset! l_parameterMetadata (GDParameterMetadata/jnew_5 l_type @l_supplementaryInformation l_parameterIsOptional l_description false))
        (JR/invoke (JR/fget this :parameterMetadataList) :jm_add_1 @l_parameterMetadata)
        this))
(JR/signature 'GDExpressionMetadata :jm_addParameter_4 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z" 'jm_addParameter_4)

    
(defn jm_addCodeOnlyParameter_2 [this p_type p_supplementaryInformation]
  (let [ l_type p_type l_supplementaryInformation p_supplementaryInformation l_parameterMetadata (volatile! nil)]
        (vreset! l_parameterMetadata (GDParameterMetadata/jnew_5 l_type l_supplementaryInformation false (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING) true))
        (JR/invoke (JR/fget this :parameterMetadataList) :jm_add_1 @l_parameterMetadata)
        this))
(JR/signature 'GDExpressionMetadata :jm_addCodeOnlyParameter_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_addCodeOnlyParameter_2)

    
(defn jm_setHidden_0 [this]
  (let []
        (JR/fset this :shown false)
        this))



