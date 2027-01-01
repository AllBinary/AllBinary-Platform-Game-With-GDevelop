# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDVideoTimeline
extends JObject

const jinterfaces_GDVideoTimeline = " "
const jclassname_GDVideoTimeline = "org.allbinary.game.layout.GDVideoTimeline"
var frames_pGDVideoTimeline = 0
var stripSize_pGDVideoTimeline = 0
var rate_pGDVideoTimeline = 0.0
var time_pGDVideoTimeline = 0.0
var playing_pGDVideoTimeline = false
var loop_pGDVideoTimeline = false
var muted_pGDVideoTimeline = false
var toggleHeld_pGDVideoTimeline = false
var playingAtToggle_pGDVideoTimeline = false
var volume_pGDVideoTimeline = 0.0
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDVideoTimeline()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDVideoTimeline()
    EMPTY = value
    return value

static var jclinitstate_GDVideoTimeline = false
static func jclinit_GDVideoTimeline():
    if jclinitstate_GDVideoTimeline:
        return
    jclinitstate_GDVideoTimeline = true
    EMPTY = GDVideoTimeline.new().jinit_GDVideoTimeline_5(0, 1, 1.0, false, 0.0)

func jfields_GDVideoTimeline():
    return self

func jinit_GDVideoTimeline_5(frames, stripSize, rate, loop, volume):
    jclinit_GDVideoTimeline()
    super.jinit_JObject_0()
    self.jfields_GDVideoTimeline()
    if (((frames < 0) or (stripSize < 1)) or (not ((rate > 0.0)))):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Invalid video dimensions"))
        return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.frames_pGDVideoTimeline = frames
    self.stripSize_pGDVideoTimeline = stripSize
    self.rate_pGDVideoTimeline = rate
    self.loop_pGDVideoTimeline = loop
    self.volume_pGDVideoTimeline = Math.max_2(0, Math.min_2(100, volume))
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func toggleRequested_1(down):
    var edge = ((down and (not self.toggleHeld_pGDVideoTimeline)) and (self.frames_pGDVideoTimeline > 0))
    if edge:
        self.playingAtToggle_pGDVideoTimeline = self.playing_pGDVideoTimeline
    self.toggleHeld_pGDVideoTimeline = (down and (self.frames_pGDVideoTimeline > 0))
    return edge

func play_0():
    if (self.frames_pGDVideoTimeline == 0):
        return
    if ((self.time_pGDVideoTimeline >= duration_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        self.time_pGDVideoTimeline = 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.playing_pGDVideoTimeline = true

func pause_0():
    self.playing_pGDVideoTimeline = false

func playing_0():
    return self.playing_pGDVideoTimeline

func wasPlaying_0():
    return self.playingAtToggle_pGDVideoTimeline

func looping_0():
    return self.loop_pGDVideoTimeline

func muted_0():
    return self.muted_pGDVideoTimeline

func loop_1(enabled):
    if (self.frames_pGDVideoTimeline > 0):
        self.loop_pGDVideoTimeline = enabled

func mute_1(enabled):
    if (self.frames_pGDVideoTimeline > 0):
        self.muted_pGDVideoTimeline = enabled

func volume_1(value):
    if (self.frames_pGDVideoTimeline > 0):
        self.volume_pGDVideoTimeline = Math.max_2(0, Math.min_2(100, value))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func volume_0():
    return self.volume_pGDVideoTimeline

func duration_0():
    return (float(float(self.frames_pGDVideoTimeline)) / self.rate_pGDVideoTimeline)

func time_0():
    return self.time_pGDVideoTimeline

func seek_1(seconds):
    if (((self.frames_pGDVideoTimeline > 0) and (not Double.isNaN_1(seconds)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN68417 = duration_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.time_pGDVideoTimeline = Math.max_2(0, Math.min_2(jcN68417, seconds))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func advance_1(milliseconds):
    if ((not self.playing_pGDVideoTimeline) or (milliseconds <= 0)):
        return
    self.time_pGDVideoTimeline = (self.time_pGDVideoTimeline + (float(milliseconds) * 0.001))
    if ((self.time_pGDVideoTimeline >= duration_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        if self.loop_pGDVideoTimeline:
            var jcN68716 = duration_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.time_pGDVideoTimeline = J.jfrem(self.time_pGDVideoTimeline, jcN68716)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            var jcN68654 = duration_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.time_pGDVideoTimeline = jcN68654
            if jexc_pending[0] and JThrowable.pending != null: return
            self.playing_pGDVideoTimeline = false
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func frame_0():
    return Math.max_2(0, Math.min_2((((int(self.frames_pGDVideoTimeline - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jd2i(((self.time_pGDVideoTimeline * self.rate_pGDVideoTimeline)))))

func strip_0():
    var jcN68921 = frame_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jdiv(jcN68921, self.stripSize_pGDVideoTimeline)

func offset_0():
    var jcN68978 = frame_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jrem(jcN68978, self.stripSize_pGDVideoTimeline)

