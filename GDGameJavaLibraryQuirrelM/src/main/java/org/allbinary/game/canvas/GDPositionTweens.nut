// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Updates position relative to the layer's current position, including camera scrolling. 
::GDPositionTweens <- class(::JObject) {
    static jclassname = "GDPositionTweens";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    lockObject = null;
    active = null;
    sceneTransitions = null;
    cameraTransitions = null;
    completed = null;

    function initFields_GDPositionTweens() {
        this.lockObject = ::JObject().jinit_JObject_0();
        this.active = ::ArrayList().jinit_ArrayList_0();
        this.sceneTransitions = ::ArrayList().jinit_ArrayList_0();
        this.cameraTransitions = ::ArrayList().jinit_ArrayList_0();
        this.completed = ::WeakHashMap().jinit_WeakHashMap_0();
    }

    function jinit_GDPositionTweens_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPositionTweens();
        return this;
    }
    

    function eased_2(t, easing) {
        local progress = 0.0;
        if ((::jcall("swingFrom", "equals_1", easing) || ::jcall("easeInBack", "equals_1", easing))) {
            progress = ((t * t) * (((2.70158 * t) - 1.70158)));
        } else if ((::jcall("swingTo", "equals_1", easing) || ::jcall("easeOutBack", "equals_1", easing))) {
            local u = (t - 1.0);
            progress = (((u * u) * (((2.70158 * u) + 1.70158))) + 1.0);
        } else if (::jcall("bouncePast", "equals_1", easing)) {
            local center = ((t < ((1.0).tofloat() / 2.75)) ? 0 : ((t < ((2.0).tofloat() / 2.75)) ? 1.5 : ((t < (2.5 / 2.75)) ? 2.25 : 2.625)));
            local distance = ((2.75 * t) - center);
            progress = ((center == 0.0) ? (distance * distance) : ((((center == 1.5) ? 1.25 : ((center == 2.25) ? 1.0625 : 1.015625))) - (distance * distance)));
        } else if (::jcall("easeOutQuad", "equals_1", easing)) {
            progress = (t * ((2.0 - t)));
        } else if (::jcall("easeInOutQuad", "equals_1", easing)) {
            progress = ((t < 0.5) ? ((2.0 * t) * t) : (1.0 - ((2.0 * ((1.0 - t))) * ((1.0 - t)))));
        } else if (::jcall("easeInOutCubic", "equals_1", easing)) {
            progress = ((t < 0.5) ? (((4.0 * t) * t) * t) : (1.0 - (((4.0 * ((1.0 - t))) * ((1.0 - t))) * ((1.0 - t)))));
        } else if (::jcall("easeInOutSine", "equals_1", easing)) {
            progress = (((1.0 - ::Math.cos_1((t * ::Math.staticGet_PI())))) / (2.0).tofloat());
        } else if (::jcall("easeOutSine", "equals_1", easing)) {
            progress = ::Math.sin_1(((t * ::Math.staticGet_PI()) / (2.0).tofloat()));
        } else if (::jcall("easeOutExpo", "equals_1", easing)) {
            progress = ((t >= 1.0) ? 1 : (1.0 - ::Math.pow_2(2, ((::jint(-10)).tofloat() * t))));
        } else if (::jcall("easeOutCubic", "equals_1", easing)) {
            local inverse = (1.0 - t);
            progress = (1.0 - ((inverse * inverse) * inverse));
        } else if (::jcall("easeInCirc", "equals_1", easing)) {
            progress = (1.0 - ::Math.sqrt_1(::Math.max_2(0, (1.0 - (t * t)))));
        } else if (::jcall("easeInCubic", "equals_1", easing)) {
            progress = ((t * t) * t);
        } else {
            progress = t;
        }
        return progress;
    }
    

    function startCamera_7(state, name, layer, x, y, easing, duration) {
        {
            for (local i = ::jint(this.cameraTransitions.size_0() - 1); (i >= 0); i--) {
                local prior = this.cameraTransitions.get_1(i);
                if ((::jcall(prior.name, "equals_1", name) || ::jcall(prior.layer, "equals_1", layer))) {
                    this.cameraTransitions.remove_1(i);
                }
            }
            local camera = ::GDPositionTweens_CameraTransition().jinit_GDPositionTweens_CameraTransition_7(state, name, layer, x, y, easing, duration);
            if (!camera.update_1(camera.start)) {
                this.cameraTransitions.add_1(camera);
            }
        }
    }
    

    function startSceneVariable_8(scene, variables, name, path, target, easing, start, duration) {
        {
            for (local index = ::jint(this.sceneTransitions.size_0() - 1); (index >= 0); index--) {
                if (::jcall(this.sceneTransitions.get_1(index).name, "equals_1", name)) {
                    this.sceneTransitions.remove_1(index);
                }
            }
            local transition = ::GDPositionTweens_SceneTransition().jinit_GDPositionTweens_SceneTransition_8(scene, variables, name, path, target, easing, start, duration);
            if (!transition.update_1(start)) {
                this.sceneTransitions.add_1(transition);
            }
        }
    }
    

    function startVariable_9(layer, name, path, variables, target, easing, start, duration, destroy) {
        this.schedule_1(::GDPositionTweens_VariableTransition().jinit_GDPositionTweens_VariableTransition_9(layer, name, path, variables, target, easing, start, duration, destroy));
    }
    

    function stop_3(layer, name, finish) {
        {
            for (local index = ::jint(this.active.size_0() - 1); (index >= 0); index--) {
                local item = this.active.get_1(index);
                if (((item.layer == layer) && ::jcall(item.name, "equals_1", name))) {
                    this.active.remove_1(index);
                    if ((finish && item.update_1((item.start + item.duration)))) {
                        this.complete_1(item);
                    }
                }
            }
        }
    }
    

    function clear_0() {
        {
            this.active.clear_0();
            this.sceneTransitions.clear_0();
            this.cameraTransitions.clear_0();
            this.completed.clear_0();
        }
    }
    

    function finished_2(layer, name) {
        {
            return (this.completed.containsKey_1(layer.gdObject) && ::jcall(this.completed.get_1(layer.gdObject), "contains_1", name));
        }
    }
    

    function complete_1(transition) {
        if (((transition.layer.gdObject != transition.owner) || transition.layer.isDestroyed_0())) {
            this.completed.remove_1(transition.owner);
            return;
        }
        if (!this.completed.containsKey_1(transition.layer.gdObject)) {
            this.completed.put_2(transition.layer.gdObject, ::HashSet().jinit_HashSet_0());
        }
        this.completed.get_1(transition.layer.gdObject).add_1(transition.name);
    }
    

    function progress_3(layer, name, now) {
        {
            foreach (item in ::jforeach(this.active)) {
                if ((((item.layer == layer) && (item.owner == layer.gdObject)) && ::jcall(item.name, "equals_1", name))) {
                    return item.progress_1(now);
                }
            }
            return (this.finished_2(layer, name) ? 1.0 : 0.0);
        }
    }
    

    function playing_2(layer, name) {
        {
            foreach (item in ::jforeach(this.active)) {
                if ((((item.layer == layer) && (item.owner == layer.gdObject)) && ::jcall(item.name, "equals_1", name))) {
                    return true;
                }
            }
            return false;
        }
    }
    

    function start_8(layer, name, horizontal, target, easing, now, duration, destroy) {
        this.schedule_1(::GDPositionTweens_Transition().jinit_GDPositionTweens_Transition_8(layer, name, horizontal, target, easing, now, duration, destroy));
    }
    

    function startSize_8(layer, name, width, target, easing, now, duration, destroy) {
        local item = ::GDPositionTweens_Transition().jinit_GDPositionTweens_Transition_8(layer, name, width, target, easing, now, duration, destroy);
        item.resizing = true;
        item.initialSize = (width ? layer.gdObject.width : layer.gdObject.height);
        item.distance = (target - item.initialSize);
        this.schedule_1(item);
    }
    

    function startOpacity_7(layer, name, target, easing, now, duration, destroy) {
        local transition = ::GDPositionTweens_Transition().jinit_GDPositionTweens_Transition_8(layer, name, true, layer.getXP_0(), easing, now, duration, destroy);
        transition.alpha = true;
        transition.initialOpacity = layer.gdObject.opacity;
        transition.distance = (::Math.max_2(0, ::Math.min_2(255, target)) - transition.initialOpacity);
        this.schedule_1(transition);
    }
    

    function startScale_8(layer, name, x, y, easing, now, duration, destroy) {
        local transition = ::GDPositionTweens_Transition().jinit_GDPositionTweens_Transition_8(layer, name, true, layer.getXP_0(), easing, now, duration, destroy);
        transition.scaling = true;
        transition.initialScaleX = layer.gdObject.scaleX;
        transition.initialScaleY = layer.gdObject.scaleY;
        transition.distance = (x - transition.initialScaleX);
        transition.otherDistance = (y - transition.initialScaleY);
        layer.setScalable_0();
        this.schedule_1(transition);
    }
    

    function startAngle_7(layer, name, target, easing, now, duration, destroy) {
        local transition = ::GDPositionTweens_Transition().jinit_GDPositionTweens_Transition_8(layer, name, true, layer.getXP_0(), easing, now, duration, destroy);
        transition.angular = true;
        transition.initialAngle = layer.gdObject.Angle_0();
        transition.distance = (target - transition.initialAngle);
        this.schedule_1(transition);
    }
    

    function startPosition_8(layer, name, x, y, easing, now, duration, destroy) {
        local transition = ::GDPositionTweens_Transition().jinit_GDPositionTweens_Transition_8(layer, name, true, x, easing, now, duration, destroy);
        transition.otherDistance = (y - (layer.getYP_0()).tofloat());
        this.schedule_1(transition);
    }
    

    function schedule_1(next) {
        {
            for (local index = ::jint(this.active.size_0() - 1); (index >= 0); index--) {
                local item = this.active.get_1(index);
                if (((item.layer == next.layer) && ::jcall(item.name, "equals_1", next.name))) {
                    this.active.remove_1(index);
                }
            }
            if (this.completed.containsKey_1(next.layer.gdObject)) {
                this.completed.get_1(next.layer.gdObject).remove_1(next.name);
            }
            if (next.update_1(next.start)) {
                this.complete_1(next);
            } else {
                this.active.add_1(next);
            }
        }
    }
    

    function update_1(now) {
        {
            for (local index = ::jint(this.cameraTransitions.size_0() - 1); (index >= 0); index--) {
                if (this.cameraTransitions.get_1(index).update_1(now)) {
                    this.cameraTransitions.remove_1(index);
                }
            }
            for (local index = ::jint(this.sceneTransitions.size_0() - 1); (index >= 0); index--) {
                if (this.sceneTransitions.get_1(index).update_1(now)) {
                    this.sceneTransitions.remove_1(index);
                }
            }
            for (local index = ::jint(this.active.size_0() - 1); (index >= 0); index--) {
                local transition = this.active.get_1(index);
                if (transition.update_1(now)) {
                    this.active.remove_1(index);
                    this.complete_1(transition);
                }
            }
        }
    }
}

::GDPositionTweens_CameraTransition <- class(::JObject) {
    static jclassname = "GDPositionTweens_CameraTransition";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    state = null;
    name = null;
    layer = null;
    easing = null;
    fromX = 0;
    fromY = 0;
    toX = 0.0;
    toY = 0.0;
    start = 0;
    duration = 0;

    function initFields_GDPositionTweens_CameraTransition() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDPositionTweens_CameraTransition_7(state, name, layer, x, y, easing, duration) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDPositionTweens_CameraTransition();
            this.state = state;
            this.name = name;
            this.layer = layer;
            this.easing = easing;
            this.fromX = state.cameraLeft_1(layer);
            this.fromY = state.cameraTop_1(layer);
            this.toX = x;
            this.toY = y;
            this.start = state.sceneTime_0();
            this.duration = duration;
            return this;
        }
        

        function update_1(now) {
            local t = ((this.duration <= 0) ? 1 : ::Math.max_2(0, ::Math.min_2(1, ::jfdiv(((((now - this.start))).tofloat()).tofloat(), (this.duration).tofloat()))));
            local progress = ((t >= 1.0) ? 1 : ::GDPositionTweens.eased_2(t, this.easing));
            this.state.centerWorldView_3(this.layer, ::jint(::Math.round_1(((this.fromX).tofloat() + (((this.toX - (this.fromX).tofloat())) * progress)))), ::jint(::Math.round_1(((this.fromY).tofloat() + (((this.toY - (this.fromY).tofloat())) * progress)))));
            return (t >= 1.0);
        }
}

::GDPositionTweens_SceneTransition <- class(::JObject) {
    static jclassname = "GDPositionTweens_SceneTransition";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    scene = null;
    variables = null;
    name = null;
    path = null;
    easing = null;
    initial = 0.0;
    target = 0.0;
    start = 0;
    duration = 0;

    function initFields_GDPositionTweens_SceneTransition() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDPositionTweens_SceneTransition_8(scene, variables, name, path, target, easing, start, duration) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDPositionTweens_SceneTransition();
            this.scene = scene;
            this.variables = variables;
            this.name = name;
            this.path = path;
            this.target = target;
            this.easing = easing;
            this.start = start;
            this.duration = duration;
            local value = variables.get_2(scene, path);
            this.initial = (::jinstanceof(value, "Number") ? ::jcall((value), "doubleValue_0") : 0);
            return this;
        }
        

        function update_1(now) {
            local t = ((this.duration <= 0) ? 1 : ::Math.min_2(1, ::Math.max_2(0, ::jfdiv(((((now - this.start))).tofloat()).tofloat(), (this.duration).tofloat()))));
            local value = ((t >= 1.0) ? this.target : (this.initial + (((this.target - this.initial)) * ::GDPositionTweens.eased_2(t, this.easing))));
            this.variables.set_3(this.scene, this.path, value);
            return (t >= 1.0);
        }
}

::GDPositionTweens_Transition <- class(::JObject) {
    static jclassname = "GDPositionTweens_Transition";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    layer = null;
    owner = null;
    name = null;
    horizontal = false;
    distance = 0.0;
    angular = false;
    resizing = false;
    scaling = false;
    initialScaleX = 0.0;
    initialScaleY = 0.0;
    initialSize = 0;
    alpha = false;
    initialOpacity = 0.0;
    initialAngle = 0;
    easing = null;
    start = 0;
    duration = 0;
    destroy = false;
    advanced = 0;
    otherDistance = 0.0;
    otherAdvanced = 0;

    function initFields_GDPositionTweens_Transition() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDPositionTweens_Transition_8(layer, name, horizontal, target, easing, start, duration, destroy) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDPositionTweens_Transition();
            this.layer = layer;
            this.owner = layer.gdObject;
            this.name = name;
            this.horizontal = horizontal;
            this.distance = (target - (((horizontal ? layer.getXP_0() : layer.getYP_0()))).tofloat());
            this.easing = easing;
            this.start = start;
            this.duration = duration;
            this.destroy = destroy;
            return this;
        }
        

        function progress_1(now) {
            return ((this.duration <= 0) ? 1.0 : ::Math.max_2(0, ::Math.min_2(1, ::jfdiv(((((now - this.start))).tofloat()).tofloat(), (this.duration).tofloat()))));
        }
        

        function update_1(now) {
            if (((this.layer.gdObject != this.owner) || this.layer.isDestroyed_0())) {
                return true;
            }
            local t = this.progress_1(now);
            this.apply_1(::GDPositionTweens.eased_2(t, this.easing));
            if (((t >= 1.0) && this.destroy)) {
                this.layer.setDestroyed_1(true);
            }
            return (t >= 1.0);
        }
        

        function apply_1(progress) {
            local amount = ::jint(::Math.round_1((this.distance * progress)));
            local delta = ::jint(amount - this.advanced);
            this.advanced = amount;
            local otherAmount = ::jint(::Math.round_1((this.otherDistance * progress)));
            local otherDelta = ::jint(otherAmount - this.otherAdvanced);
            this.otherAdvanced = otherAmount;
            if (this.scaling) {
                this.owner.scaleX = ::jtofloat(((this.initialScaleX + (this.distance * progress))));
                this.owner.scaleY = ::jtofloat(((this.initialScaleY + (this.otherDistance * progress))));
                this.layer.updateGDObject_1(0);
            } else if (this.resizing) {
                local dimension = ::Math.max_2(0, ::jint(this.initialSize + amount));
                this.layer.gdObject.updateSize_2((this.horizontal ? dimension : this.layer.gdObject.width), (this.horizontal ? this.layer.gdObject.height : dimension));
                this.layer.updateSize_0();
            } else if (this.alpha) {
                this.layer.gdObject.opacity = ::jtofloat(((this.initialOpacity + (this.distance * progress))));
                this.layer.updateGDObject_1(0);
            } else if (this.angular) {
                if ((delta != 0)) {
                    this.layer.gdObject.setAngle_2(::jshort((::jint(this.initialAngle + amount))), this.layer);
                }
            } else if (((delta != 0) || (otherDelta != 0))) {
                this.layer.setPosition_3(::jint(this.layer.getXP_0() + ((this.horizontal ? delta : otherDelta))), ::jint(this.layer.getYP_0() + ((this.horizontal ? otherDelta : delta))), this.layer.getZP_0());
                this.layer.updateGDObject_1(0);
            }
        }
}

::GDPositionTweens_VariableTransition <- class(::GDPositionTweens_Transition) {
    static jclassname = "GDPositionTweens_VariableTransition";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    variables = null;
    path = null;
    initial = 0.0;
    target = 0.0;

    function initFields_GDPositionTweens_VariableTransition() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDPositionTweens_VariableTransition_9(layer, name, path, variables, target, easing, start, duration, destroy) {
            ::GDPositionTweens_Transition.jinit_GDPositionTweens_Transition_8.call(this, layer, name, true, layer.getXP_0(), easing, start, duration, destroy);
            this.initFields_GDPositionTweens_VariableTransition();
            this.variables = variables;
            this.path = path;
            this.target = target;
            local value = variables.get_2(this.owner, path);
            this.initial = (::jinstanceof(value, "Number") ? ::jcall((value), "doubleValue_0") : 0.0);
            return this;
        }
        

        function apply_1(progress) {
            this.variables.set_3(this.owner, this.path, ((progress == 1.0) ? this.target : (this.initial + (((this.target - this.initial)) * progress))));
        }
}


