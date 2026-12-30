#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/gdevelop/json/event/GDEvent.rkt")
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./GDIncludeConfigFactory.rkt" (GDIncludeConfigFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/gdevelop/json/event/GDEvent.rkt"))

(define GDLinkEvent%
  (class GDEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.builtin.GDLinkEvent")
    (field [f_logUtil JR.null])
    (field [f_target JR.null])
    (field [f_includeConfig 0])
    (field [f_eventsGroupName JR.null])
    (field [f_includeStart 0])
    (field [f_includeEnd 0])
    (field [f_linkWasInvalid #f])))
(define (GDLinkEvent.jclassValue) GDLinkEvent%)
(JR.registerType "GDLinkEvent" GDLinkEvent%)

(JR.registerClass! GDLinkEvent% GDEvent% #f)

(define (GDLinkEvent.jinit_2 this _type _jsonObject)
  (GDEvent.jinit_2 this _type _jsonObject)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (let ([_gdProjectStrings JR.null][_includeConfigFactory JR.null][_includeJSONObject JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (void)
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _includeConfigFactory (GDIncludeConfigFactory.jm_getInstance_0))
        (set! _includeJSONObject (JR.send _jsonObject jm_getJSONObject_1 (JR.get-field f_INCLUDE _gdProjectStrings)))
        (JR.set-field! f_includeConfig this (JR.send _includeJSONObject jm_getInt_1 (JR.get-field f_INCLUDE_CONFIG _gdProjectStrings)))
        (JR.set-field! f_target this (JR.send _jsonObject jm_getString_1 (JR.get-field f_TARGET _gdProjectStrings)))
        (if (= (JR.get-field f_includeConfig this) (JR.get-field f_INCLUDE_ALL _includeConfigFactory))
            (begin
            (JR.set-field! f_eventsGroupName this (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0))))
            (if (= (JR.get-field f_includeConfig this) (JR.get-field f_INCLUDE_EVENTS_GROUP _includeConfigFactory))
            (begin
            (JR.set-field! f_eventsGroupName this (JR.send _includeJSONObject jm_getString_1 (JR.get-field f_EVENTS_GROUP _gdProjectStrings))))
            (begin
            (JR.set-field! f_eventsGroupName this (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings) (JR.newException "Exception")))))
        (JR.set-field! f_includeStart this 0)
        (JR.set-field! f_includeEnd this 0)
        (JR.set-field! f_linkWasInvalid this #f))))
(define (GDLinkEvent.jnew_2 _type _jsonObject)
  (JR.clinitChain GDEvent%)
  (define this (new GDLinkEvent% [jclass "GDLinkEvent"]))
  (GDLinkEvent.jinit_2 this _type _jsonObject)
  this)



