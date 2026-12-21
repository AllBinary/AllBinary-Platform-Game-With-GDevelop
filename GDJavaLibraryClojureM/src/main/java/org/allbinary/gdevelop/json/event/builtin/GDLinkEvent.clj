;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(ns GDLinkEvent)

(JR/register 'GDLinkEvent 'GDEvent '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :target nil)
  (JR/fdefault this :includeConfig 0)
  (JR/fdefault this :eventsGroupName nil)
  (JR/fdefault this :includeStart 0)
  (JR/fdefault this :includeEnd 0)
  (JR/fdefault this :linkWasInvalid false)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_includeConfigFactory (volatile! nil) l_includeJSONObject (volatile! nil) l_commonStrings (volatile! nil)]
        (GDEvent/jinit_2 this l_type l_jsonObject) (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_includeConfigFactory (JR/scall 'GDIncludeConfigFactory :jm_getInstance_0))
        (vreset! l_includeJSONObject (JR/invoke l_jsonObject :jm_getJSONObject_1 (JR/fget @l_gdProjectStrings :INCLUDE)))
        (JR/fset this :includeConfig (JR/invoke @l_includeJSONObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :INCLUDE_CONFIG)))
        (JR/fset this :target (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :TARGET)))
        (if (== (JR/fget this :includeConfig) (JR/fget @l_includeConfigFactory :INCLUDE_ALL))
            (do
            (JR/fset this :eventsGroupName (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING)))
            (if (== (JR/fget this :includeConfig) (JR/fget @l_includeConfigFactory :INCLUDE_EVENTS_GROUP))
            (do
            (JR/fset this :eventsGroupName (JR/invoke @l_includeJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :EVENTS_GROUP))))
            (do
            (JR/fset this :eventsGroupName (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING))
            (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget @l_commonStrings :EXCEPTION) this (JR/fget @l_commonStrings :CONSTRUCTOR) (JR/jvm-new java.lang.Exception)))))
        (JR/fset this :includeStart 0)
        (JR/fset this :includeEnd 0)
        (JR/fset this :linkWasInvalid false))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDLinkEvent)] (jinit_2 o p_type p_jsonObject) o))



