# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDVoiceRecognition
extends JObject

const jinterfaces_GDVoiceRecognition = " "
const jclassname_GDVoiceRecognition = "org.allbinary.game.canvas.GDVoiceRecognition"
var status_pGDVoiceRecognition = ""
var error_pGDVoiceRecognition = ""
var result_pGDVoiceRecognition = ""
var success_pGDVoiceRecognition = false
var failed_pGDVoiceRecognition = false

func jfields_GDVoiceRecognition():
    return self

func jinit_GDVoiceRecognition_0():
    super.jinit_JObject_0()
    self.jfields_GDVoiceRecognition()
    return self

func listen_1(language):
    reject_1("Speech recognition unavailable")
    if jexc_pending[0] and JThrowable.pending != null: return

func begin_1(message):
    self.success_pGDVoiceRecognition = false
    self.failed_pGDVoiceRecognition = false
    self.error_pGDVoiceRecognition = ""
    self.result_pGDVoiceRecognition = ""
    self.status_pGDVoiceRecognition = message

func reject_1(message):
    begin_1(message)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.error_pGDVoiceRecognition = message
    self.failed_pGDVoiceRecognition = true

func recognized_1(text):
    begin_1("Recognized")
    if jexc_pending[0] and JThrowable.pending != null: return
    self.result_pGDVoiceRecognition = text
    self.success_pGDVoiceRecognition = true

func success_0():
    return self.success_pGDVoiceRecognition

func failed_0():
    return self.failed_pGDVoiceRecognition

func status_0():
    return self.status_pGDVoiceRecognition

func error_0():
    return self.error_pGDVoiceRecognition

func result_0():
    return self.result_pGDVoiceRecognition

