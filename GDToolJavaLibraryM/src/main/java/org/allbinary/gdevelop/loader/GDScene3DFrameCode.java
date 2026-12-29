package org.allbinary.gdevelop.loader;

import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONObject;

/** Translate scalar frame expressions to Java while generating the JOGL application. */
final class GDScene3DFrameCode {
    private static final String ACTOR_TYPE=Boolean.getBoolean("gd.scene3d.web") ? "Actor" : Boolean.getBoolean("gd.scene3d.android") ? "GlesActor" : "Piece";
    private final String source;
    private int index;

    private GDScene3DFrameCode(final String expression) { this.source=expression; }

    private static String literal(final String value) { return JSONObject.quote(value); }
    private static String layer(final String value) {
        return value.trim().isEmpty() ? literal("") : expression(value);
    }
    private static String key(final String name) {
        final int open=name.indexOf('[');
        if (open<0) { return literal(name); }
        final int close=name.indexOf(']',open);
        if (close<0) { throw new IllegalArgumentException(name); }
        final String index=name.substring(open+1,close);
        if (!index.isEmpty() && Character.isJavaIdentifierStart(index.charAt(0)) && index.indexOf('(')<0 && index.indexOf(' ')<0) {
            return "this.indexedKey("+literal(name.substring(0,open))+","+literal(index)+",this.variable("+literal(index)+"))+"+key(name.substring(close+1));
        }
        return literal(name.substring(0,open+1))+"+(int)("+expression(name.substring(open+1,close))+")+"+key(name.substring(close));
    }

    private static String reference(final String name) { return "this.first(" + literal(name) + ")"; }
    private static String memberKey(final String name) {
        final int open=name.indexOf('[');
        if (open<0) { return literal(name); }
        final int close=name.indexOf(']',open);
        final String index=name.substring(open+1,close);
        if (index.indexOf('.')>=0) {
            return literal(name.substring(0,open)+".")+"+"+textExpression(index);
        }
        return key(name);
    }

    private void space() {
        while (this.index<this.source.length() && Character.isWhitespace(this.source.charAt(this.index))) { this.index++; }
    }

    private boolean take(final char ch) {
        this.space();
        if (this.index<this.source.length() && this.source.charAt(this.index)==ch) { this.index++; return true; }
        return false;
    }

    private String parse(final int priority) {
        String term=this.atom();
        while (true) {
            this.space();
            if (this.index==this.source.length()) { break; }
            final char symbol=this.source.charAt(this.index);
            final int rank=symbol=='+' || symbol=='-' ? 1 : symbol=='*' || symbol=='/' ? 2 : 0;
            if (rank<=priority) { break; }
            this.index++;
            term="(" + term + " " + symbol + " " + this.parse(rank) + ")";
        }
        return term;
    }

    private String atom() {
        if (this.take('+')) { return this.atom(); }
        if (this.take('-')) { return "(-" + this.atom()+")"; }
        if (this.take('(')) {
            final String value=this.parse(0);
            if (!this.take(')')) { throw new IllegalArgumentException(this.source); }
            return value;
        }
        if (this.take('"')) {
            final int begin=this.index;
            final int end=this.source.indexOf('"',begin);
            if (end<0) { throw new IllegalArgumentException(this.source); }
            this.index=end+1;
            return literal(this.source.substring(begin,end));
        }
        final int start=this.index;
        while (this.index<this.source.length()) {
            final char ch=this.source.charAt(this.index);
            if (ch=='[') {
                final int end=this.source.indexOf(']',this.index);
                if (end<0) { throw new IllegalArgumentException(this.source); }
                this.index=end+1;
                continue;
            }
            if (!(Character.isJavaIdentifierPart(ch) || ch=='.' || ch==':')) { break; }
            this.index++;
        }
        if (start==this.index) { throw new IllegalArgumentException(this.source); }
        final String name=this.source.substring(start,this.index);
        if (Character.isDigit(name.charAt(0))) { return Double.toString(Double.parseDouble(name)); }
        final int dot=name.indexOf('.');
        if (!this.take('(')) {
            if (name.contains("[")) {
                if (dot>0 && dot<name.indexOf('[') && name.indexOf(']',dot)==name.length()-1 && name.indexOf('(')<0) {
                    final String path=key(name);
                    return "(this.numbers.containsKey("+path+")?this.variable("+path+"):"
                            +reference(name.substring(0,dot))+".variables.getOrDefault("+memberKey(name.substring(dot+1))+",0.0))";
                }
                return "this.variable("+key(name)+")";
            }
            if (dot<0) { return "this.variable("+literal(name)+")"; }
            return "(this.numbers.containsKey("+literal(name)+") ? this.variable("+literal(name)+") : "
                    +reference(name.substring(0,dot))+".variables.getOrDefault("+literal(name.substring(dot+1))+",0.0))";
        }
        if (dot>0 && name.endsWith(".Variable")) {
            final int end=this.source.indexOf(')',this.index);
            final String variable=this.source.substring(this.index,end).trim();
            this.index=end+1;
            return reference(name.substring(0,dot))+".variables.getOrDefault("+literal(variable)+",0.0)";
        }
        if (name.equals("ObjectVarToJSON") || name.endsWith(".VariableChildCount")) {
            final int end=this.source.indexOf(')',this.index);
            final String argument=this.source.substring(this.index,end).trim();
            this.index=end+1;
            if (name.equals("ObjectVarToJSON")) {
                final int separator=argument.indexOf(',');
                return "this.records.json("+reference(argument.substring(0,separator).trim())+","+literal(argument.substring(separator+1).trim())+")";
            }
            return "this.records.size("+reference(name.substring(0,dot))+","+literal(argument)+")";
        }
        if (name.equals("VariableChildCount") || name.equals("Variable") || name.startsWith("Scene3D::Camera") || name.equals("CameraCenterX") || name.equals("CameraCenterY")) {
            final int end=this.source.indexOf(')',this.index);
            if (end<0) { throw new IllegalArgumentException(this.source); }
            final String argument=this.source.substring(this.index,end).trim();
            this.index=end+1;
            switch (name) {
                case "VariableChildCount": return "this.childCount("+key(argument)+")";
                case "Variable": return "this.variable("+key(argument)+")";
                case "CameraCenterX": return argument.isEmpty() || argument.startsWith("\"\"") ? "this.cameraX" : "(this.width/2.0)";
                case "CameraCenterY": return argument.isEmpty() || argument.startsWith("\"\"") ? "this.cameraY" : "(this.height/2.0)";
                case "Scene3D::CameraZ": return "this.cameraZ";
                case "Scene3D::CameraFov": return "this.fov";
                case "Scene3D::CameraRotationX": return "this.viewPitch()";
                case "Scene3D::CameraRotationY": return "this.cameraRoll";
                default: throw new IllegalArgumentException(name);
            }
        }
        if (name.endsWith(".AngleToObject")) {
            final int end=this.source.indexOf(')',this.index);
            if (end<0) { throw new IllegalArgumentException(this.source); }
            final String target=literal(this.source.substring(this.index,end).trim());
            final String subject=literal(name.substring(0,dot));
            this.index=end+1;
            return "Math.toDegrees(Math.atan2(this.centerY("+target+")-this.centerY("+subject+"),this.centerX("+target+")-this.centerX("+subject+")))";
        }
        if (name.endsWith(".Distance") || name.endsWith(".Object3D::Distance3D")) {
            final int end=this.source.indexOf(')',this.index);
            if (end<0) { throw new IllegalArgumentException(this.source); }
            final String target=this.source.substring(this.index,end).trim();
            this.index=end+1;
            return (name.endsWith("Distance3D")?"this.distance3D(":"this.separation(")+literal(name.substring(0,dot))+","+literal(target)+")";
        }
        if (name.equals("StrLength")) {
            final int end=this.source.indexOf(')',this.index);
            if (end<0) { throw new IllegalArgumentException(this.source); }
            final String argument=this.source.substring(this.index,end).trim();
            this.index=end+1;
            return "this.textValue("+literal(argument)+").length()";
        }
        if (name.equals("SceneInstancesCount") || name.equals("PickedInstancesCount")) {
            final int end=this.source.indexOf(')',this.index);
            if (end<0) { throw new IllegalArgumentException(this.source); }
            final String group=this.source.substring(this.index,end).trim();
            this.index=end+1;
            if (name.equals("PickedInstancesCount")) {
                return "(this.selection.containsKey("+literal(group)+") ? 1 : this.matching("+literal(group)+").size())";
            }
            return "this.count("+literal(group)+")";
        }
        if ("ToNumber".equals(name)) {
            final int begin=this.index;
            this.parse(0);
            final String argument=this.source.substring(begin,this.index);
            if (!this.take(')')) { throw new IllegalArgumentException(this.source); }
            return "this.numberValue("+textExpression(argument)+")";
        }
        final ArrayList<String> args=new ArrayList<>();
        if (!this.take(')')) {
            do { args.add(this.parse(0)); } while (this.take(','));
            if (!this.take(')')) { throw new IllegalArgumentException(this.source); }
        }
        switch (name) {
            case "StartedTouchOrMouseId": return "(this.justPressed ? 1.0 : 0.0)";
            case "TouchX": return "this.pointerOnLayerX()";
            case "TouchY": return "this.pointerOnLayerY()";
            case "DistanceBetweenPositions": return "Math.hypot("+args.get(0)+"-"+args.get(2)+","+args.get(1)+"-"+args.get(3)+")";
            case "Raycaster3D::Distance": return "this.rayDistance";
            case "Raycaster3D::IntersectionX": return "this.rayX";
            case "Raycaster3D::IntersectionY": return "this.rayY";
            case "Raycaster3D::IntersectionZ": return "this.rayZ";
            case "sign": return "Math.signum("+args.get(0)+")";
            case "sin": case "cos": case "asin": case "atan2": case "pow": return "Math."+name+"("+String.join(",",args)+")";
            case "CameraWidth": return "((double)this.width)";
            case "CameraHeight": return "((double)this.height)";
            case "CameraX": return args.isEmpty() || "\"\"".equals(args.get(0)) ? "this.cameraX" : "(this.width/2.0)";
            case "CameraY": return args.isEmpty() || "\"\"".equals(args.get(0)) ? "this.cameraY" : "(this.height/2.0)";
            case "UI_OptionsModal.Volume": return "this.variable(\"$volume\")";
            case "UI_OptionsModal.Sensitivity": return "this.variable(\"$sensitivity\")";
            case "UI_CountryTile.Index": return "this.first(\"UI_CountryTile\").variables.getOrDefault(\"Index\",0.0)";
            case "XFromAngleAndDistance": case "YFromAngleAndDistance":
                return "(Math."+(name.startsWith("X") ? "cos" : "sin")+"(Math.toRadians("+args.get(0)+"))*"+args.get(1)+")";
            case "min": case "max": return "Math."+name+"("+String.join(",",args)+")";
            case "lerp": return "this.lerp("+String.join(",",args)+")";
            case "mod": return "this.modulo("+args.get(0)+","+args.get(1)+")";
            case "RandomWithStep": return "this.randomStep("+String.join(",",args)+")";
            case "abs": return "Math.abs("+args.get(0)+")";
            case "CameraAngle": return "this.viewAngle()";
            case "AngleBetweenPositions":
                return "Math.toDegrees(Math.atan2(("+args.get(3)+")-("+args.get(1)+"),("+args.get(2)+")-("+args.get(0)+")))";
            case "ToString": return "this.displayNumber("+args.get(0)+")";
            case "NewLine": return literal("\n");
            case "ToRad": return "Math.toRadians("+args.get(0)+")";
            case "sqrt": return "Math.sqrt("+args.get(0)+")";
            case "LastPressedKey": return "this.lastPressedKey";
            case "SubStr": return "this.substring("+String.join(",",args)+")";
            case "roundTo": return "this.roundDigits("+args.get(0)+","+args.get(1)+")";
            case "AngleDifference": return "Math.IEEEremainder(("+args.get(0)+")-("+args.get(1)+"),360)";
            case "SpriteMultitouchJoystick::StickAngle": return "this.stickAngle("+args.get(1)+",(int)("+args.get(0)+"))";
            case "atan": return "Math.atan("+args.get(0)+")";
            case "ToDeg": return "Math.toDegrees("+args.get(0)+")";
            case "Random": return "Math.floor(Math.random()*("+args.get(0)+"+1))";
            case "RandomInRange": return "Math.floor(this.lerp("+args.get(0)+",("+args.get(1)+"+1),Math.random()))";
            case "RandomFloat": return "(Math.random()*("+args.get(0)+"))";
            case "RandomFloatInRange": return "this.lerp("+args.get(0)+","+args.get(1)+",Math.random())";
            case "SceneWindowWidth": return "this.width";
            case "GlobalVolume": return "this.globalVolume";
            case "SceneWindowHeight": return "this.height";
            case "MousePointerLock::MovementX": return "this.deltaX";
            case "MousePointerLock::MovementY": return "this.deltaY";
            case "clamp": return "Math.max("+args.get(1)+",Math.min("+args.get(2)+","+args.get(0)+"))";
            case "TimeDelta": return "seconds";
            case "TimeScale": return "this.clockScale";
            case "TimeFormatter::SecondsToHHMMSS000": return "this.timerText("+args.get(0)+")";
            case "TimeFromStart": return "this.timeFromStart()";
            case "TimerElapsedTime": return "this.timer("+args.get(0)+")";
            case "ScreenWidth": return "this.width";
            case "round": return "Math.round("+args.get(0)+")";
            // This SWT launcher has no registered gamepad provider.
            case "Gamepads::StickForceX": case "Gamepads::StickForceY": return "0.0";
            case "ceil": return "Math.ceil("+args.get(0)+")";
            case "floor": return "Math.floor("+args.get(0)+")";
            case "MouseX": case "CursorX": return args.isEmpty() || "\"\"".equals(args.get(0)) ? "this.cursorX" : "this.pointerOnLayerX()";
            case "CameraBorderRight": return "((double)this.width)";
            case "CameraBorderLeft": return "0.0";
            case "CameraBorderBottom": return "((double)this.height)";
            case "CameraBorderTop": return "0.0";
            case "MouseY": case "CursorY": return args.isEmpty() || "\"\"".equals(args.get(0)) ? "this.cursorY" : "this.pointerOnLayerY()";
            case "PinchGesture::CurrentCenterX": return "this.pinchCenter(true)";
            case "PinchGesture::CurrentCenterY": return "this.pinchCenter(false)";
            case "SpriteMultitouchJoystick::StickForceX": case "SpriteMultitouchJoystick::StickForceY":
                return "this.axis("+name.endsWith("X")+","+args.get(1)+",(int)("+args.get(0)+"))";
            default:
                if (dot>=0) {
                    final String owner=reference(name.substring(0,dot));
                    switch (name.substring(dot+1)) {
                        case "PlayerBehavior::Id": case "ExplosionBehavior::PlayerId": return "this.bombs.id("+owner+")";
                        case "Value": return owner+".variables.getOrDefault(\"Value\",0.0)";
                        case "Health::Health": return owner+".health";
                        case "Health::MaxHealth": return owner+".maxHealth";
                        case "PlayerName": return "this.textValue("+literal(name.substring(0,dot)+".PlayerName")+")";
                        case "TweenBehavior::Progress": return "this.tweens.progress("+owner+","+args.get(0)+")";
                        case "StickForceX": case "StickForceY": return "this.stick("+literal(name.substring(0,dot))+")."+(name.endsWith("X")?"dx":"dy");
                        case "StickAngle": case "StickForce":
                            final String joystick="this.stick("+literal(name.substring(0,dot))+")";
                            return name.endsWith("StickAngle") ? "Math.toDegrees(Math.atan2("+joystick+".dy,"+joystick+".dx))"
                                    : "Math.hypot("+joystick+".dx,"+joystick+".dy)";
                        case "Physics3D::LinearVelocityX": return owner+".vx";
                        case "Scale::Value": return owner+".currentScale()";
                        case "Physics3D::LinearVelocityLength": return owner+".velocityLength()";
                        case "Physics3D::LinearVelocityY": return owner+".vy";
                        case "TopRotation": return owner+".turrets.get(0).yaw";
                        case "CannonAngle": return owner+".turrets.get(0).elevation";
                        case "AimDirectionX": case "AimDirectionY": case "AimDirectionZ":
                        case "MuzzleX": case "MuzzleY": case "MuzzleZ":
                            return owner+".turrets.get(0).vector("+name.substring(dot+1).startsWith("Muzzle")+")["+
                                    "XYZ".indexOf(name.charAt(name.length()-1))+"]";
                        case "XFromAngleAndDistance": return "(this.centerX("+literal(name.substring(0,dot))+")+Math.cos(Math.toRadians("+args.get(0)+"))*"+args.get(1)+")";
                        case "BoundingBoxLeft": return owner+".x";
                        case "BoundingBoxTop": return owner+".y";
                        case "BoundingBoxBottom": return "("+owner+".y+"+owner+".height)";
                        case "BoundingBoxRight": return "("+owner+".x+"+owner+".width)";
                        case "Width": return "this.dimension("+literal(name.substring(0,dot))+",true)";
                        case "Height": return "this.dimension("+literal(name.substring(0,dot))+",false)";
                        case "BoundingBoxCenterX": case "CenterX": return "this.centerX("+literal(name.substring(0,dot))+")";
                        case "BoundingBoxCenterY": case "CenterY": return "this.centerY("+literal(name.substring(0,dot))+")";
                        case "Animation::Name": return "this.marker("+literal(name.substring(0,dot))+").animation";
                        case "X": return "this.objectX("+literal(name.substring(0,dot))+")";
                        case "Y": return "this.objectY("+literal(name.substring(0,dot))+")";
                        case "Object3D::CenterZ": return owner+".centerZ()";
                        case "OverlayProjection::OverlayX": return "this.overlayCoordinate("+owner+",true,"+args.get(2)+")";
                        case "OverlayProjection::OverlayY": return "this.overlayCoordinate("+owner+",false,"+args.get(2)+")";
                        case "FieldZ": return "this.fields.height("+literal(name.substring(0,dot))+","+args.get(0)+","+args.get(1)+")";
                        case "GroundZ": return "this.terrainZ("+literal(name.substring(0,dot))+","+args.get(0)+","+args.get(1)+")";
                        case "ObjectName": return owner+".name";
                        case "Object3D::Depth": return owner+".depth";
                        case "NavMeshCharacter::DestinationX": return "this.navigator("+owner+").targetX";
                        case "NavMeshCharacter::DestinationY": return "this.navigator("+owner+").targetY";
                        case "Z": case "Object3D::Z": return "this.objectZ("+literal(name.substring(0,dot))+")";
                        case "Angle": return owner+".angle";
                        case "RotationX": return owner+".rotationX";
                        case "ThirdPersonCamera::ElevationAngleOffset": return "this.elevationOffset";
                        case "ThirdPersonCamera::TargetedRotationAngle": return "this.targetAngle";
                        case "PhysicsCharacter3D::ForwardAngle": return owner+".angle";
                        case "RotationY": return owner+".rotationY";
                        case "ObjectTimerElapsedTime": return "this.clock("+literal(name.substring(0,dot))+","+args.get(0)+")";
                        case "PointX": case "PointY":
                            return owner+".point("+args.get(0)+","+name.endsWith("PointX")+")";
                        case "Object3D::RotationX": return owner+".rotationX";
                        case "Object3D::RotationY": return owner+".rotationY";
                        case "ThirdPersonCamera::Distance": return owner+".distance";
                        default: break;
                    }
                }
                throw new IllegalArgumentException(this.source);
        }
    }

    private static String tween(final String name,final JSONArray p) {
        final String action=name.substring(name.lastIndexOf("::")+2);
        final String kind=action.substring(action.startsWith("AddTextObject")?13:9,action.lastIndexOf("Tween"));
        final boolean spatial=p.getString(2).equals("Object3D");
        final int id=spatial?3:2;
        final int first=id+1;
        final String object=reference(p.getString(0));
        final String key=expression(p.getString(id));
        final boolean old=!spatial && name.startsWith("Tween::Add");
        final boolean pair=kind.equals("Position") || kind.equals("Scale") && !action.endsWith("3");
        final boolean variable=kind.equals("Variable");
        final int ease=first+(pair?2:variable?(old?3:2):1);
        final String tail=","+expression(p.getString(ease))+",("+expression(p.getString(ease+1))+")"+(old?"/1000.0":"")+")";
        final String call="this.tweens.start("+object+","+key+",";
        if (kind.equals("Color")) {
            return "this.tweens.tint("+object+","+key+","+textExpression(p.getString(first))+tail;
        }
        if (variable) {
            final String field=literal(p.getString(first));
            final String initial=old ? object+".variables.put("+field+",(double)("+expression(p.getString(first+1))+")); " : "";
            return initial+call+field+","+expression(p.getString(ease-1))+tail;
        }
        if (pair) {
            final String stem=kind.equals("Scale")?"Scale":"";
            return call+literal(stem+"X")+","+expression(p.getString(first))+tail+"; "
                    +call+literal(stem+"Y")+","+expression(p.getString(first+1))+tail;
        }
        String field=kind;
        if (kind.startsWith("Position")) { field=kind.substring("Position".length()); }
        if (kind.equals("CharacterSize")) { field="Height"; }
        return call+literal(field)+","+expression(p.getString(first))+tail;
    }

    static String expression(final String value) {
        final GDScene3DFrameCode parser=new GDScene3DFrameCode(value);
        final String result=parser.parse(0);
        if (parser.index!=value.length()) { throw new IllegalArgumentException(value); }
        return result;
    }

    static boolean offlineRequest(final String operation) {
        return !System.getProperty("gd.offline.unavailableServices","").isEmpty()
                && (operation.startsWith("Leaderboards::") || operation.startsWith("PlayerAuthentication::")
                    || operation.startsWith("LeaderboardDialog::") || operation.startsWith("Multiplayer::"));
    }

    static String unavailable(final String operation,final JSONArray parameters) {
        if (!GDScene3DFrameCode.offlineRequest(operation)) { throw new IllegalArgumentException("Unsupported online service "+operation); }
        switch (operation) {
            case "Leaderboards::DisplayLeaderboard": return "this.leaderboardUnavailable=true";
            case "LeaderboardDialog::LeaderboardDialog::SetDefaultPlayerName":
                return "this.strings.put("+literal(parameters.getString(0)+".PlayerName")+","+textExpression(parameters.getString(2))+")";
            case "LeaderboardDialog::LeaderboardDialog::SetScore":
                return "this.labels.get("+literal(parameters.getString(0))+").update(\"Score: \"+this.displayNumber("+expression(parameters.getString(2))+"))";
            case "LeaderboardDialog::LeaderboardDialog::IsRestartClicked":
                return "this.clickName.equals("+literal(parameters.getString(0)+"#Restart")+")";
            case "LeaderboardDialog::LeaderboardDialog::IsScoreSubmitted":
            case "Multiplayer::HasLobbyGameJustStarted": return "false";
            case "Multiplayer::OpenGameLobbies": return "this.lobbyUnavailable=true";
            case "Multiplayer::MultiplayerObjectBehavior::TakeObjectOwnership":
                return "this.localPlayers.add("+reference(parameters.getString(0))+")";
            case "Multiplayer::MultiplayerObjectBehavior::IsObjectOwnedByCurrentPlayer":
                return "this.localPlayers.contains("+reference(parameters.getString(0))+")";
            case "Leaderboards::SaveConnectedPlayerScore": return "this.failedScores.add("+textExpression(parameters.getString(1))+")";
            case "PlayerAuthentication::DisplayAuthenticationBanner":
            case "PlayerAuthentication::OpenAuthenticationWindow": return "this.authenticationRequested=true";
            case "PlayerAuthentication::HideAuthenticationBanner": return "this.authenticationRequested=false";
            case "PlayerAuthentication::IsPlayerAuthenticated":
            case "Leaderboards::IsSaving": return "false";
            case "Leaderboards::IsLeaderboardViewErrored": return "this.leaderboardUnavailable";
            case "Leaderboards::HasLastSaveErrored": return "this.failedScores.contains("+textExpression(parameters.getString(0))+")";
            default: throw new IllegalArgumentException("Unsupported offline service "+operation);
        }
    }

    static String valueAction(final String operation, final JSONArray parameters) {
        final boolean volume="SetGlobalVolume".equals(operation);
        final String current=volume ? "this.globalVolume" : reference(parameters.getString(0))+".variables.get(\"Value\")";
        final String value=expression(parameters.getString(2));
        final String operator=parameters.getString(1);
        final String updated;
        switch (operator) {
            case "=": updated=value; break;
            case "+": case "-": case "*": case "/": updated=current+operator+"("+value+")"; break;
            default: throw new IllegalArgumentException("Value operation "+parameters);
        }
        if (volume) { return "this.globalVolume=Math.max(0,Math.min(100,"+updated+"))"; }
        return "this.widgets.setSlider("+literal(parameters.getString(0))+","+updated+")";
    }

    static String storageAction(final String operation, final JSONArray parameters) {
        final String args=textExpression(parameters.getString(0))+","+textExpression(parameters.getString(1))+",";
        switch (operation) {
            case "ReadNumberFromStorage": return "this.readNumber("+args+key(parameters.getString(3))+")";
            case "ReadStringFromStorage": return "this.readText("+args+key(parameters.getString(3))+")";
            case "EcrireFichierExp": return "this.saveNumber("+args+expression(parameters.getString(2))+")";
            case "EcrireFichierTxt": return "this.saveText("+args+textExpression(parameters.getString(2))+")";
            default: throw new IllegalArgumentException("Unsupported storage operation "+operation);
        }
    }

    static String swipeAction(final String operation,final JSONArray parameters) {
        if ("SwipeGesture::EnableSwipeDetection".equals(operation)) {
            return "this.swipe.enable("+Boolean.parseBoolean(parameters.getString(1))+")";
        }
        if (!"=".equals(parameters.getString(1))) { throw new IllegalArgumentException("Swipe layer operator "+parameters); }
        return "this.swipe.layer="+textExpression(parameters.getString(2));
    }

    static String setPanelText(final JSONArray parameters) {
        if (!"=".equals(parameters.getString(1))) { throw new IllegalArgumentException("Panel label operation "+parameters); }
        final String name=literal(parameters.getString(0));
        final String text=textExpression(parameters.getString(2));
        return "{ final "+GDScene3DFrameCode.ACTOR_TYPE+" previousPanel=this.selection.get("+name+"); "
                +"for (final "+GDScene3DFrameCode.ACTOR_TYPE+" panel : this.matching("+name+")) { "
                +"this.selection.put("+name+",panel); this.labels.get(this.widgets.panelLabel(panel)).update("+text+"); } "
                +"if (previousPanel!=null) { this.selection.put("+name+",previousPanel); } else { this.selection.remove("+name+"); } }";
    }

    static String textExpression(final String value) {
        final GDScene3DFrameCode parser=new GDScene3DFrameCode(value);
        final StringBuilder result=new StringBuilder();
        do {
            parser.space();
            final int start=parser.index;
            final String token=parser.parse(1);
            final String raw=value.substring(start,parser.index).trim();
            if (result.length()>0) { result.append("+"); }
            if (raw.startsWith("\"") || raw.startsWith("ToString(") || raw.startsWith("SubStr(") || raw.equals("NewLine()") || raw.startsWith("ObjectVarToJSON(")
                    || raw.endsWith(".ObjectName()") || raw.startsWith("TimeFormatter::") || raw.endsWith(".PlayerName()")) { result.append(token); }
            else if (raw.contains("[") && raw.indexOf('.')>0 && raw.indexOf('.')<raw.indexOf('[') && raw.indexOf('(')<0) {
                final String path=key(raw);
                result.append("(this.strings.containsKey(").append(path).append(")?this.textValue(").append(path).append("):")
                        .append(reference(raw.substring(0,raw.indexOf('.')))).append(".text(").append(memberKey(raw.substring(raw.indexOf('.')+1))).append("))");
            }
            else if (raw.contains("[") && (raw.indexOf('(')<0 || raw.indexOf('(')>raw.indexOf('['))) { result.append("this.textValue(").append(key(raw)).append(")"); }
            else if (raw.indexOf('(')<0 && Character.isJavaIdentifierStart(raw.charAt(0))) {
                final int dot=raw.indexOf('.');
                if (dot<0) { result.append("this.textValue(").append(literal(raw)).append(")"); }
                else {
                    // A nested scene string has the same syntax as an object variable.
                    final String path=literal(raw);
                    result.append("(this.strings.containsKey(").append(path).append(") || this.numbers.containsKey(")
                            .append(path).append(") ? this.textValue(").append(path).append(") : ")
                            .append(reference(raw.substring(0,dot))).append(".text(").append(literal(raw.substring(dot+1))).append("))");
                }
            } else { result.append("this.displayNumber(").append(token).append(")"); }
        } while (parser.take('+'));
        if (parser.index!=value.length()) { throw new IllegalArgumentException(value); }
        return result.toString();
    }

    static String numericAssignment(final String target, final JSONArray params, final int index) {
        final String operator=params.getString(index);
        switch (operator) {
            case "=": case "+": case "-": case "*": case "/":
                return target+("=".equals(operator) ? "=" : operator+"=")+"("+expression(params.getString(index+1))+")";
            default: throw new IllegalArgumentException("Unsupported numeric assignment "+operator);
        }
    }

    private static String comparison(final String operator) {
        switch (operator) {
            case "=": return " == ";
            case "<": case ">": case "<=": case ">=": case "!=": return " "+operator+" ";
            default: throw new IllegalArgumentException(operator);
        }
    }

    private static String conditions(final JSONArray list, final String join) {
        final ArrayList<String> tests=new ArrayList<>();
        for (int i=0;i<list.length();i++) {
            final JSONObject op=list.getJSONObject(i);
            final JSONObject type=op.getJSONObject("type");
            final String name=type.getString("value");
            final JSONArray p=op.getJSONArray("parameters");
            final String test;
            switch (name) {
                case "PickAllInstances": continue;
                case "AirHockeyUI::UI_OptionsModal::IsOpen": test="this.variable(\"$options\")!=0"; break;
                case "AirHockeyUI::UI_OptionsModal::IsBackClicked": test="this.clickName.equals("+literal(p.getString(0)+"#BackButton")+")"; break;
                case "AirHockeyUI::UI_Announcement::IsShowing": test="this.variable(\"$showing\")!=0"; break;
                case "AirHockeyUI::UI_ResultMenu::IsReplayClicked": test="this.clickName.equals("+literal(p.getString(0)+"#ReplayButton")+")"; break;
                case "AirHockeyUI::UI_CountryTile::IsClicked": test="this.pickedControl("+literal(p.getString(0))+",this.clickName)"; break;
                case "PanelSpriteButton::PanelSpriteButton::IsActivated": test="this.activePanel("+literal(p.getString(0))+")"; break;
                case "AreObjectAssetsLoaded": test="this.templates.containsKey("+textExpression(p.getString(1))+")"; break;
                case "SoundPlaying":
                    if (!Boolean.getBoolean("allbinary.test.mute")) { throw new IllegalArgumentException(name); }
                    test="false"; break;
                case "PosX":
                    if ("=".equals(p.getString(1))) {
                        test="this.atCoordinate("+literal(p.getString(0))+",true,"+expression(p.getString(2))+")";
                        break;
                    }
                    if (!"<".equals(p.getString(1))) { throw new IllegalArgumentException(op.toString()); }
                    test="this.leftOf("+literal(p.getString(0))+","+expression(p.getString(2))+")";
                    break;
                case "PickedInstancesCount":
                    test="this.pickedCount("+literal(p.getString(0))+")"+comparison(p.getString(1))+expression(p.getString(2));
                    break;
                case "ButtonStates::ButtonFSM::IsPressedOutside":
                    test="(this.heldButton("+literal(p.getString(0))+") && !this.overButton("+literal(p.getString(0))+"))"; break;
                case "ButtonStates::ButtonFSM::IsPressed": test="this.heldButton("+literal(p.getString(0))+")"; break;
                case "BuiltinCommonInstructions::Once": continue;
                case "Toolbar::Toolbar::SelectedTool":
                    test=("!=".equals(p.getString(1))?"!":"")+"this.tool("+literal(p.getString(0))+").equals("+expression(p.getString(2))+")";
                    break;
                case "SceneInstancesCount": test="this.count("+literal(p.getString(1))+")"+comparison(p.getString(2))+expression(p.getString(3)); break;
                case "PosY":
                    test="=".equals(p.getString(1)) ? "this.atCoordinate("+literal(p.getString(0))+",false,"+expression(p.getString(2))+")"
                            : reference(p.getString(0))+".y"+comparison(p.getString(1))+expression(p.getString(2));
                    break;
                case "CenterY": test="this.centerY("+literal(p.getString(0))+")"+comparison(p.getString(1))+expression(p.getString(2)); break;
                case "SceneJustBegins": test="this.firstFrame"; break;
                case "GroupExists":
                    test="this.groupExists("+textExpression(p.getString(0))+","+textExpression(p.getString(1))+")"; break;
                case "Leaderboards::IsSaving": case "Leaderboards::IsLeaderboardViewErrored":
                case "LeaderboardDialog::LeaderboardDialog::IsRestartClicked": case "LeaderboardDialog::LeaderboardDialog::IsScoreSubmitted":
                case "Multiplayer::HasLobbyGameJustStarted": case "Multiplayer::MultiplayerObjectBehavior::IsObjectOwnedByCurrentPlayer":
                case "Leaderboards::HasLastSaveErrored": case "PlayerAuthentication::IsPlayerAuthenticated":
                    test=GDScene3DFrameCode.unavailable(name,p); break;
                case "SwipeGesture::DistanceX":
                    test="this.swipe.distanceX"+comparison(p.getString(1))+expression(p.getString(2)); break;
                case "SwipeGesture::HasSwipeJustEnded": test="this.swipe.ended"; break;
                case "SwipeGesture::Distance":
                    test="Math.hypot(this.swipe.distanceX,this.swipe.distanceY)"+comparison(p.getString(1))+expression(p.getString(2)); break;
                case "SwipeGesture::DistanceY":
                    test="this.swipe.distanceY"+comparison(p.getString(1))+expression(p.getString(2)); break;
                case "SwipeGesture::SwipeDirection_4way":
                    test="this.swipe.direction.equals("+textExpression(p.getString(1))+")"; break;
                case "DoubleClick::HasSimpleClicked": test="this.releasedLeft"; break;
                case "RTSUnitSelection::IsSelected":
                case "RTSUnitSelection::IsPreSelected":
                    test=reference(p.getString(1))+(name.endsWith("IsSelected")?".selectedUnit":".pendingUnit"); break;
                case "FireBullet::FireBullet::HasJustFired":
                    test="this.fired.contains("+literal(p.getString(0))+")"; break;
                case "NumberObjectVariable":
                    test=reference(p.getString(0))+".variables.getOrDefault("+literal(p.getString(1))+",0.0).doubleValue()"
                            +comparison(p.getString(2))+expression(p.getString(3)); break;
                case "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged":
                    test="this.widgets.dragging("+literal(p.getString(0))+")"; break;
                case "Tween::IsPlaying": test="this.tweens.playing("+reference(p.getString(0))+","+expression(p.getString(2))+")"; break;
                case "ObjectVariableAsBoolean":
                case "BooleanObjectVariable":
                    test="("+reference(p.getString(0))+".variables.getOrDefault("+literal(p.getString(1))+",0.0)!=0)=="
                            +Boolean.parseBoolean(p.getString(2)); break;
                case "Raycaster3D::Distance":
                    test="this.rayDistance"+comparison(p.getString(1))+expression(p.getString(2)); break;
                case "Raycaster3D::RaycastBetweenPosition":
                    test=(Boolean.getBoolean("gd.scene3d.android") ? "this.segment(" : "GDSceneCharacter3D.segment(this,")+literal(p.getString(1))+","+expression(p.getString(2))+","+expression(p.getString(3))+","
                            +expression(p.getString(4))+","+expression(p.getString(5))+","+expression(p.getString(6))+","+expression(p.getString(7))+")";
                    break;
                case "StringObjectVariable":
                    test=("!=".equals(p.getString(2))?"!":"")+reference(p.getString(0))+".text("+literal(p.getString(1))+").equals("+textExpression(p.getString(3))+")"; break;
                case "Distance3D":
                    test="this.distance3D("+literal(p.getString(0))+","+literal(p.getString(1))+")<="+expression(p.getString(2));
                    break;
                case "Distance":
                    final String subject=literal(p.getString(0));
                    final String other=literal(p.getString(1));
                    final boolean nearest=i+1<list.length()
                            && "PickNearest".equals(list.getJSONObject(i+1).getJSONObject("type").getString("value"))
                            && p.getString(0).equals(list.getJSONObject(i+1).getJSONArray("parameters").optString(0));
                    test="this.inRange("+subject+","+other+","+expression(p.getString(2))+","+nearest+")"; break;
                case "Physics3D::Collision":
                    test="this.spheres.collision("+literal(p.getString(0))+","+literal(p.getString(2))+")"; break;
                case "Physics3D::PhysicsCharacter3D::IsOnFloor":
                    test="this.controller("+reference(p.getString(0))+").grounded()"; break;
                case "Physics3D::PhysicsCharacter3D::IsFalling":
                    test="this.controller("+reference(p.getString(0))+").falling()"; break;
                case "Physics3D::IsObjectOnGivenFloor":
                    test="this.controller("+reference(p.getString(0))+").standingOn("+literal(p.getString(2))+")"; break;
                case "SpriteMultitouchJoystick::IsButtonPressed":
                    test="this.jumpingButton()"; break;
                case "Physics3D::CollisionStarted":
                    test="this.startedContact("+literal(p.getString(0))+","+literal(p.getString(2))+")"; break;
                case "NavMeshPathfinding::PathFound":
                case "PathfindingBehavior::PathFound":
                    test="this.navigator("+literal(p.getString(0))+").found"; break;
                case "Raycaster3D::RaycastWithAngle":
                    test=(Boolean.getBoolean("gd.scene3d.android") ? "this.ray(" : "GDSceneCharacter3D.ray(this,")+literal(p.getString(1))+","+expression(p.getString(2))+","+expression(p.getString(3))+","
                        +expression(p.getString(4))+","+expression(p.getString(5))+","+expression(p.getString(6))+","+expression(p.getString(7))+")"; break;
                case "Raycaster3D::RaycastFromCameraCenter":
                    test=(Boolean.getBoolean("gd.scene3d.android") ? "this.cameraRay(" : "GDSceneCharacter3D.raycast(this,")+literal(p.getString(1))+","+expression(p.getString(2))+")";
                    break;
                case "Player::PlayerBehavior::Id":
                case "Bomb::ExplosionBehavior::PlayerId":
                    test="this.bombs.id("+reference(p.getString(0))+")"+comparison(p.getString(2))+expression(p.getString(3)); break;
                case "Player::PlayerBehavior::CanPutBomb":
                    test="this.bombs.canPlace("+reference(p.getString(0))+")"; break;
                case "Player::PlayerBehavior::IsDead":
                    test="this.bombs.dead("+reference(p.getString(0))+")"; break;
                case "Player::PlayerAnimator::CanRespawn":
                    test="this.bombs.canRespawn(this.bombs.currentPlayer())"; break;
                case "Respawn::Respawn::IsInvincible":
                    test="this.bombs.invincible("+reference(p.getString(0))+")"; break;
                case "Bomb::BombBehavior::IsReadyToExplode":
                    test="this.bombs.ready("+literal(p.getString(0))+")"; break;
                case "SystemInfo::IsMobile":
                case "SystemInfo::HasTouchScreen": test=Boolean.toString(Boolean.getBoolean("gd.scene3d.android")); break;
                case "Gamepads::C_Button_pressed":
                case "Gamepads::C_Button_released":
                case "SpriteMultitouchJoystick::MultitouchButton::IsReleased":
                    // No native touchscreen or gamepad provider is registered on this SWT path.
                    test="false"; break;
                case "InteractPrompt::InteractPrompt::WasTriggered":
                    test="this.prompts.get("+literal(p.getString(0))+").triggered"; break;
                case "PanelSpriteButton::PanelSpriteButton::IsPressed":
                    test="(this.heldButton("+literal(p.getString(0))+") && this.widgets.pickPanel("+literal(p.getString(0))
                            +",this.pointerOnLayerX(),this.pointerOnLayerY()))"; break;
                case "SpriteMultitouchJoystick::MultitouchButton::IsPressed":
                    test="this.heldButton("+literal(p.getString(0))+")"; break;
                case "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide":
                    test="this.stickStarted("+literal(p.getString(1))+","+expression(p.getString(2))+")"; break;
                case "HasAnyTouchOrMouseStarted": test="this.justPressed"; break;
                case "StringVariable": test=("!=".equals(p.getString(1))?"!":"")+"this.strings.getOrDefault("+key(p.getString(0))+",\"\").equals("+textExpression(p.getString(2))+")"; break;
                case "TextContainerCapability::TextContainerBehavior::Value":
                    test=("!=".equals(p.getString(2))?"!":"")+"this.labelText("+literal(p.getString(0))+").equals("+textExpression(p.getString(3))+")"; break;
                case "IsMouseWheelScrollingUp": test="this.wheel>0"; break;
                case "IsMouseWheelScrollingDown": test="this.wheel<0"; break;
                case "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled": test="this.clickName.equals("+literal(p.getString(0))+")"; break;
                case "SpriteToggleSwitch::SpriteToggleSwitch::IsChecked": test="this.tool("+literal(p.getString(0))+").equals(\"Checked\")"; break;
                case "KeyReleased": test="this.events.released.contains("+literal(p.getString(1))+")"; break;
                case "KeyPressed": test="this.key("+literal(p.getString(1))+")"; break;
                case "MouseButtonReleased": test="Right".equals(p.getString(1)) ? "this.releasedRight" : "this.releasedLeft"; break;
                case "Angle": test=reference(p.getString(0))+".angle"+comparison(p.getString(1))+expression(p.getString(2)); break;
                case "HasTouchEnded": test="(this.releasedLeft && "+expression(p.getString(1))+"==1)"; break;
                case "BooleanVariable":
                case "SceneVariableAsBoolean":
                    test="(this.variable("+memberKey(p.getString(0))+")!=0)=="+Boolean.parseBoolean(p.getString(1));
                    break;
                case "Tween::SceneTweenIsPlaying": test="this.events.playing("+expression(p.getString(1))+")"; break;
                case "Tween::SceneTweenHasFinished": test="this.events.finished("+expression(p.getString(1))+")"; break;
                case "BuiltinCommonInstructions::CompareNumbers":
                    test=expression(p.getString(0))+comparison(p.getString(1))+expression(p.getString(2));
                    break;
                case "BuiltinCommonInstructions::And":
                    test=op.has("subInstructions") ? conditions(op.getJSONArray("subInstructions")," && ") : "false";
                    break;
                case "VarObjetTxt":
                    if (!p.getString(2).equals("=")) { throw new IllegalArgumentException(op.toString()); }
                    test="this.events.pickText("+literal(p.getString(0))+","+literal(p.getString(1))+","+expression(p.getString(3))+")";
                    break;
                case "VarScene":
                case "NumberVariable": test="this.variable("+key(p.getString(0))+")"+comparison(p.getString(1))+expression(p.getString(2)); break;
                case "CompareTimer": test="this.timer("+expression(p.getString(1))+")"+comparison(p.getString(2))+expression(p.getString(3)); break;
                case "MouseButtonFromTextReleased":
                    test=p.getString(1).contains("Right") ? "this.releasedRight" : "this.releasedLeft";
                    break;
                case "Collision3D::AreWithinDistance":
                    test="this.events.withinDistance("+literal(p.getString(1))+","+literal(p.getString(2))+","+expression(p.getString(3))+")"; break;
                case "MousePointerLock::IsMoving": test="this.deltaX!=0 || this.deltaY!=0"; break;
                case "AnyKeyPressed": test="this.anyKey()"; break;
                case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed": test="this.holdingStick("+literal(p.getString(0))+")"; break;
                case "MousePointerLock::isPointerLocked": test="this.pointerLocked"; break;
                case "PinchGesture::IsPinching": test="this.pinching"; break;
                case "FlippableCapability::FlippableBehavior::FlippedX":
                    test="this.clickName.equals("+literal(p.getString(0))+") && this.clickFlipped"; break;
                case "LayerVisible": test="this.visibleLayer("+GDScene3DFrameCode.layer(p.getString(1))+")"; break;
                case "PanelSpriteButton::PanelSpriteButton::IsClicked":
                case "ButtonStates::ButtonFSM::IsClicked":
                    test="(this.tweens.click("+literal(p.getString(0))+") || this.belongs(this.clickName,"+literal(p.getString(0))+"))"; break;
                case "TwoChoicesDialogBoxes::TwoChoicesDialogBox::IsYesClicked":
                case "TwoChoicesDialogBoxes::TwoChoicesDialogBox::IsNoClicked":
                    test="this.dialogChoice("+literal(p.getString(0))+","+(name.endsWith("IsYesClicked")?0:1)+")";
                    break;
                case "PickRandomInstance": test="this.pickRandom("+literal(p.getString(1))+")"; break;
                case "PickNearest":
                    test="this.nearest("+literal(p.getString(0))+","+expression(p.getString(1))+","+expression(p.getString(2))+")";
                    break;
                case "MouseButtonFromTextPressed":
                    if ("\"Right\"".equals(p.getString(1))) { test="this.rightHeld"; }
                    else if ("\"Left\"".equals(p.getString(1))) { test="this.pressed"; }
                    else { throw new IllegalArgumentException(op.toString()); }
                    break;
                case "BuiltinCommonInstructions::Not":
                    final JSONArray checks=op.getJSONArray("subInstructions");
                    if (checks.length()==2 && "PosX".equals(checks.getJSONObject(0).getJSONObject("type").getString("value"))
                            && "PosY".equals(checks.getJSONObject(1).getJSONObject("type").getString("value"))) {
                        final JSONArray x=checks.getJSONObject(0).getJSONArray("parameters");
                        final JSONArray y=checks.getJSONObject(1).getJSONArray("parameters");
                        if (!x.getString(0).equals(y.getString(0)) || !x.getString(1).equals("=") || !y.getString(1).equals("=")) {
                            throw new IllegalArgumentException("Mismatched position pick");
                        }
                        test="!this.occupied("+literal(x.getString(0))+","+expression(x.getString(2))+","+expression(y.getString(2))+")";
                    } else { test="!("+conditions(checks," && ")+")"; }
                    break;
                case "Visible": test="this.isShown("+literal(p.getString(0))+")"; break;
                case "CompareObjectTimer":
                    test="this.clock("+literal(p.getString(0))+","+expression(p.getString(1))+")"+comparison(p.getString(2))+expression(p.getString(3)); break;
                case "IsCursorOnObject": test="this.overButton("+literal(p.getString(0))+")"; break;
                case "CollisionNP": test="this.overlaps("+literal(p.getString(0))+","+literal(p.getString(1))+")"; break;
                case "CollisionPoint":
                    test="this.collisionPoint("+literal(p.getString(0))+","+expression(p.getString(1))+","+expression(p.getString(2))+")"; break;
                case "RepeatEveryXSeconds::Repeat":
                    test="this.repeatEvery("+textExpression(p.getString(1))+","+expression(p.getString(2))+")"; break;
                case "RepeatEveryXSeconds::RepeatTimer::Repeat2":
                    test=reference(p.getString(0))+".repeatAfter("+textExpression(p.getString(2))+","+expression(p.getString(3))+",this.timeFromStart())"; break;
                case "Health::Health::IsDead": test=reference(p.getString(0))+".health<=0"; break;
                case "IsOnScreen::InOnScreen::IsOnScreen":
                    test="this.inView("+reference(p.getString(0))+","+expression(p.getString(2))+")"; break;
                case "EstTourne":
                    test=reference(p.getString(0))+".facing("+reference(p.getString(1))+","+expression(p.getString(2))+")"; break;
                case "TopDownMovementBehavior::MaxSpeed":
                    test=reference(p.getString(0))+".maximum"+comparison(p.getString(2))+expression(p.getString(3)); break;
                case "Physics3D::Physics3DBehavior::LinearVelocityLength":
                    test=reference(p.getString(0))+".velocityLength()"+comparison(p.getString(2))+expression(p.getString(3)); break;
                case "Physics3D::PhysicsCar3D::IsOnFloor":
                    test=reference(p.getString(0))+".carControllers.get(0).onFloor()"; break;
                case "TopDownMovementBehavior::Speed":
                    final String movingActor=reference(p.getString(0));
                    test="Math.hypot("+movingActor+".vx,"+movingActor+".vy)"+comparison(p.getString(2))+expression(p.getString(3)); break;
                case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::Value":
                    test=reference(p.getString(0))+".variables.get(\"Value\").doubleValue()"+comparison(p.getString(1))+expression(p.getString(2)); break;
                case "AnimatableCapability::AnimatableBehavior::HasAnimationEnded":
                    test=reference(p.getString(0))+".clipEnded(this.timeFromStart())"; break;
                case "AnimatableCapability::AnimatableBehavior::Name":
                    test=("!=".equals(p.getString(2))?"!":"")+reference(p.getString(0))+".clipName.equals("+textExpression(p.getString(3))+")"; break;
                case "Tween::HasFinished":
                    test="("+reference(p.getString(0))+".finished("+expression(p.getString(2))+") || this.tweens.progress("
                            +reference(p.getString(0))+","+expression(p.getString(2))+")>=1)"; break;
                case "Tween::Exists": test=reference(p.getString(0))+".hasTween("+expression(p.getString(2))+")"; break;
                case "Raycaster3D::RaycastFromCameraPoint":
                    if (!p.getString(2).startsWith("CursorX(") || !p.getString(2).endsWith(")/SceneWindowWidth()")
                            || !p.getString(3).startsWith("CursorY(") || !p.getString(3).endsWith(")/SceneWindowHeight()")
                            || !p.getString(2).substring(7,p.getString(2).lastIndexOf(")/")).equals(
                                    p.getString(3).substring(7,p.getString(3).lastIndexOf(")/")))) {
                        throw new IllegalArgumentException("Expected normalized cursor coordinates "+p);
                    }
                    test="this.cursorRay("+literal(p.getString(1))+","+expression(p.getString(4))+")"; break;
                case "Raycaster3D::RaycastFromCameraCursor":
                    test="this.cursorRay("+literal(p.getString(1))+","+expression(p.getString(3))+")"; break;
                case "ObjectVariableChildExists":
                    test=reference(p.getString(0))+".variables.containsKey("+literal(p.getString(1)+".")+"+"+textExpression(p.getString(2))+")"; break;
                case "ObjectVariableChildCount":
                    test="this.records.size("+reference(p.getString(0))+","+literal(p.getString(1))+")"+comparison(p.getString(2))+expression(p.getString(3)); break;
                case "BuiltinCommonInstructions::CompareStrings":
                    test=("!=".equals(p.getString(1))?"!":"")+textExpression(p.getString(0))+".equals("+textExpression(p.getString(2))+")"; break;
                case "NavMeshPathfinding::DestinationReached":
                    test="this.navigator("+reference(p.getString(0))+").arrived()"; break;
                case "LinkedObjects::PickObjectsLinkedTo":
                    test="this.widgets.pick("+literal(p.getString(1))+","+reference(p.getString(2))+")"; break;
                case "WorldOverlay3D::OverlayProjection::IsVisible": test="this.inView("+reference(p.getString(0))+")"; break;
                case "BuiltinCommonInstructions::Or":
                    test=conditions(op.getJSONArray("subInstructions")," || ");
                    break;
                case "KeyFromTextJustPressed":
                    test="this.keyEdge("+expression(p.getString(1))+")"; break;
                case "KeyFromTextPressed":
                    final String key=p.getString(1);
                    test="this.key("+(key.contains(".") && !key.contains("(") ? textExpression(key) : expression(key))+")";
                    break;
                case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way":
                    test="this.stick("+literal(p.getString(0))+").points("+expression(p.getString(1))+")";
                    break;
                case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::StickForceX":
                case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::StickForceY":
                    test="this.stick("+literal(p.getString(0))+")."+(name.endsWith("X")?"dx":"dy")
                            +comparison(p.getString(1))+expression(p.getString(2));
                    break;
                case "Scene3D::Base3DBehavior::Z":
                    test=reference(p.getString(0))+".z"+comparison(p.getString(2))+expression(p.getString(3));
                    break;
                default: throw new IllegalArgumentException("Unsupported frame condition "+name);
            }
            tests.add((type.optBoolean("inverted",false) ? "!" : "")+"("+test+")");
        }
        return String.join(join,tests);
    }

    static void emit(final StringBuilder code, final JSONObject event, final GDScene3DJavaGenerator generator) {
        emit(code,event,generator,"","");
    }

    private static void emit(final StringBuilder code,final JSONObject event,final GDScene3DJavaGenerator generator,
            final String inherited,final String branch) {
        final String eventType=event.getString("type");
        if (eventType.endsWith("::Comment") || event.optBoolean("disabled",false)) { return; }
        if (branch.isEmpty() && eventType.endsWith("::Standard") && !Boolean.getBoolean("gd.scene3d.android")) {
            final JSONArray criteria=event.getJSONArray("conditions");
            for (int i=0;i<criteria.length();i++) {
                final JSONObject kind=criteria.getJSONObject(i).getJSONObject("type");
                if ("SystemInfo::HasTouchScreen".equals(kind.getString("value")) && !kind.optBoolean("inverted",false)) {
                    return;
                }
            }
        }
        if (eventType.endsWith("::Link")) {
            emitChildren(code,generator.linkedEvents(event.getString("target")),generator,inherited);
            return;
        }
        if (eventType.endsWith("::Group")) {
            emitChildren(code,event.getJSONArray("events"),generator,inherited);
            return;
        }
        final boolean repeatCount=eventType.endsWith("::Repeat");
        final String loopIndex="iteration"+code.length();
        if (eventType.endsWith("::ForEachChildVariable")) {
            if (event.getJSONArray("actions").length()!=0 || event.getJSONArray("conditions").length()!=0) {
                throw new IllegalArgumentException("Child iteration with inline rules");
            }
            final String field=event.getString("iterableVariableName");
            final String value=literal(event.getString("valueIteratorVariableName"));
            final String index=literal(event.getString("keyIteratorVariableName"));
            code.append("        for (int ").append(loopIndex).append("=0;").append(loopIndex).append("<this.childCount(").append(key(field))
                    .append(");").append(loopIndex).append("++) {\n")
                    .append("        this.strings.put(").append(value).append(",this.textValue(").append(literal(field+"[")).append("+")
                    .append(loopIndex).append("+\"]\"));\n")
                    .append("        this.numbers.put(").append(index).append(",(double)").append(loopIndex).append(");\n")
                    .append("        this.strings.put(").append(index).append(",String.valueOf(").append(loopIndex).append("));\n");
            emitChildren(code,event.getJSONArray("events"),generator,inherited);
            code.append("        }\n");
            return;
        }
        if (repeatCount) {
            final String index=loopIndex;
            code.append("        final int limit").append(index).append("=(int)(").append(expression(event.getString("repeatExpression"))).append(");\n")
                    .append("        for (int ").append(index).append("=0; ").append(index).append("<limit")
                    .append(index).append("; ").append(index).append("++) {\n");
        }
        final boolean repeated=eventType.endsWith("::While");
        if (repeated) {
            final String repeatTests=conditions(event.getJSONArray("whileConditions")," && ");
            final String limit="remaining"+code.length();
            code.append("        int ").append(limit).append("=10000;\n        while (").append(repeatTests).append(") {\n")
                    .append("            if (--").append(limit).append("<0) { throw new IllegalStateException(\"Event loop did not terminate\"); }\n");
        }
        final JSONArray criteria=event.getJSONArray("conditions");
        String filter="";
        for (int i=0;i<criteria.length();i++) {
            final JSONObject condition=criteria.getJSONObject(i);
            final String type=condition.getJSONObject("type").getString("value");
            if (("PosY".equals(type) && !generator.heightMap(condition.getJSONArray("parameters").getString(0)))
                    || "Player::PlayerBehavior::Id".equals(type) || "StringObjectVariable".equals(type) || "BooleanObjectVariable".equals(type) || "ObjectVariableAsBoolean".equals(type) || "NumberObjectVariable".equals(type) || "Tween::HasFinished".equals(type)
                    || "CompareObjectTimer".equals(type) && (generator.hockeyControls || generator.isTeam(condition.getJSONArray("parameters").getString(0)))) {
                if (generator.widgetLayout() && inherited.equals(condition.getJSONArray("parameters").getString(0))) { continue; }
                filter=condition.getJSONArray("parameters").getString(0);
                break;
            }
        }
        if (eventType.endsWith("::ForEach") && !filter.isEmpty() && !filter.equals(event.getString("object"))) {
            // A condition on another object still picks its matching instances per loop owner.
            final JSONObject inner=new JSONObject(event.toString());
            inner.put("type","BuiltinCommonInstructions::Standard");
            final JSONObject loop=new JSONObject().put("type",eventType).put("object",event.getString("object"))
                    .put("conditions",new JSONArray()).put("actions",new JSONArray()).put("events",new JSONArray().put(inner));
            GDScene3DFrameCode.emit(code,loop,generator,inherited,branch);
            return;
        }
        if (generator.dynamicLayouts && !eventType.endsWith("::ForEach") && filter.isEmpty()) {
            for (int i=0;i<criteria.length();i++) {
                final JSONObject criterion=criteria.getJSONObject(i);
                if ("CollisionNP".equals(criterion.getJSONObject("type").getString("value"))) {
                    filter=criterion.getJSONArray("parameters").getString(1);
                }
            }
        }
        if (generator.hockeyControls && criteria.length()==0 && eventType.endsWith("::Standard")
                && event.getJSONArray("actions").length()>0 && !event.has("events")) {
            final JSONArray commands=event.getJSONArray("actions");
            final String receiver=commands.getJSONObject(0).getJSONArray("parameters").optString(0);
            boolean every=true;
            for (int command=0;command<commands.length();command++) {
                final JSONObject instruction=commands.getJSONObject(command);
                final String kind=instruction.getJSONObject("type").getString("value");
                if (!receiver.equals(instruction.getJSONArray("parameters").optString(0))
                        || !("SetNumberObjectVariable".equals(kind) || "SetAngle".equals(kind) || "SetCenter".equals(kind)
                        || kind.startsWith("ResizableCapability::"))) { every=false; break; }
            }
            if (every) { filter=receiver; }
        }
        if (eventType.endsWith("::ForEach")) { filter=event.getString("object"); }
        for (int i=0;i<criteria.length();i++) {
            final JSONObject criterion=criteria.getJSONObject(i);
            if ("Raycaster3D::RaycastFromCameraCenter".equals(criterion.getJSONObject("type").getString("value"))
                    && filter.equals(criterion.getJSONArray("parameters").getString(1))) { filter=""; }
        }
        final boolean objectState=!filter.isEmpty() && (!filter.equals(inherited) || eventType.endsWith("::ForEach"));
        String active=objectState ? filter : inherited;
        final String suffix=String.valueOf(code.length());
        final String selected=literal(filter);
        if (objectState) {
            if (eventType.endsWith("::ForEach") && !event.optString("loopIndexVariable").isEmpty()) {
                code.append("        int ").append(loopIndex).append("=0;\n");
            }
            code.append("        final "+GDScene3DFrameCode.ACTOR_TYPE+" outer").append(suffix).append("=this.selection.get(").append(selected).append(");\n")
                    .append("        for (final "+GDScene3DFrameCode.ACTOR_TYPE+" actor").append(suffix).append(" : this.matching(").append(selected).append(")) {\n")
                    .append("            this.selection.put(").append(selected).append(",actor").append(suffix).append(");\n");

        }
        final StringBuilder restorePicks=new StringBuilder();
        for (int c=0;c<criteria.length();c++) {
            final JSONObject criterion=criteria.getJSONObject(c);
            final String operation=criterion.getJSONObject("type").getString("value");
            if ("ButtonStates::ButtonFSM::IsClicked".equals(operation) && generator.tweenLayout) {
                restorePicks.append("        this.selection.remove("+literal(criterion.getJSONArray("parameters").getString(0))+");\n");
            }
            if ("Raycaster3D::RaycastFromCameraCursor".equals(operation) || "Raycaster3D::RaycastFromCameraPoint".equals(operation)
                    || "LinkedObjects::PickObjectsLinkedTo".equals(operation)) {
                restorePicks.append("        this.selection.remove("+literal(criterion.getJSONArray("parameters").getString(1))+");\n");
            }
            if ("PanelSpriteButton::PanelSpriteButton::IsPressed".equals(operation)) {
                restorePicks.append("        this.selection.remove("+literal(criterion.getJSONArray("parameters").getString(0))+");\n");
            }
            if (generator.widgetLayout() && "PickAllInstances".equals(operation)) {
                final String name=literal(criterion.getJSONArray("parameters").getString(1));
                final String previous="saved"+suffix+"_"+c;
                code.append("        final "+GDScene3DFrameCode.ACTOR_TYPE+" "+previous+"=this.selection.get("+name+");\n");
                restorePicks.append("        if ("+previous+"!=null) { this.selection.put("+name+","+previous+"); }\n");
            }
            if (generator.dynamicLayouts && "CollisionNP".equals(operation) && filter.equals(criterion.getJSONArray("parameters").getString(1))) {
                restorePicks.append("        this.selection.remove("+literal(criterion.getJSONArray("parameters").getString(0))+");\n");
            }
            if (generator.panelLayout() && "CollisionNP".equals(operation)) {
                restorePicks.append("        this.selection.remove("+literal(criterion.getJSONArray("parameters").getString(1))+");\n");
            }
            if (generator.panelLayout() && "Raycaster3D::RaycastFromCameraCenter".equals(operation)) {
                restorePicks.append("        this.selection.remove("+literal(criterion.getJSONArray("parameters").getString(1))+");\n");
            }
            if ("Collision3D::AreWithinDistance".equals(operation)) {
                restorePicks.append("        this.events.all("+literal(criterion.getJSONArray("parameters").getString(2))+");\n");
            }
            if ("Physics3D::Collision".equals(operation)) {
                for (final int index : new int[]{0,2}) {
                    restorePicks.append("        this.selection.remove("+literal(criterion.getJSONArray("parameters").getString(index))+");\n");
                }
            }
            if ("PosX".equals(operation) || "PosY".equals(operation)) {
                final String tile=criterion.getJSONArray("parameters").getString(0);
                if (generator.heightMap(tile)) { restorePicks.append("        this.fields.clear("+literal(tile)+");\n"); }
            }
            if ("PickRandomInstance".equals(criterion.getJSONObject("type").getString("value"))) {
                active=criterion.getJSONArray("parameters").getString(1);
                final String key=literal(active);
                final String previous="previous"+suffix+"_"+c;
                code.append("        final "+GDScene3DFrameCode.ACTOR_TYPE+" "+previous+"=this.selection.get("+key+");\n");
                restorePicks.insert(0,"        if ("+previous+"==null) { this.selection.remove("+key+"); } else { this.selection.put("+key+","+previous+"); }\n");
            }
            if ("PinchGesture::IsPinching".equals(criterion.getJSONObject("type").getString("value"))) { generator.enablePinch(); }
            if ("PickNearest".equals(criterion.getJSONObject("type").getString("value"))) {
                active=criterion.getJSONArray("parameters").getString(0);
            }
            if ("PickAllInstances".equals(criterion.getJSONObject("type").getString("value"))) {
                code.append("        this.events.all(").append(literal(criterion.getJSONArray("parameters").getString(1))).append(");\n");
            }
        }
        final boolean pair=eventType.endsWith("::ForEach") && criteria.length()==1
                && "CollisionNP".equals(criteria.getJSONObject(0).getJSONObject("type").getString("value"))
                && !criteria.getJSONObject(0).getJSONObject("type").optBoolean("inverted",false)
                && filter.equals(criteria.getJSONObject(0).getJSONArray("parameters").getString(0));
        final String second=pair ? literal(criteria.getJSONObject(0).getJSONArray("parameters").getString(1)) : "";
        if (pair) {
            code.append("        for (final "+GDScene3DFrameCode.ACTOR_TYPE+" partner").append(suffix).append(" : this.matching(").append(second).append(")) {\n")
                    .append("            this.selection.put(").append(second).append(",partner").append(suffix).append(");\n");
        }
        String tests=pair ? "this.overlapPair(actor"+suffix+",partner"+suffix+")" : conditions(criteria," && ");
        for (int c=0;c<criteria.length();c++) {
            if (criteria.getJSONObject(c).getJSONObject("type").getString("value").endsWith("::Once")) {
                final String node=generator.dynamicLayouts && objectState ? "("+code.length()+"*31+actor"+suffix+".hashCode())" : String.valueOf(code.length());
                tests="this.once("+node+","+(tests.isEmpty()?"true":tests)+")";
            }
        }
        if (!tests.isEmpty()) { code.append("        if (").append(tests).append(") {\n"); }
        if (!branch.isEmpty()) { code.append("            ").append(branch).append("=true;\n"); }
        final StringBuilder restore=new StringBuilder();
        final JSONArray locals=event.optJSONArray("variables");
        if (locals!=null) {
            for (int n=0;n<locals.length();n++) {
                final JSONObject value=locals.getJSONObject(n);
                if ("structure".equals(value.getString("type"))) {
                    final String prefix=value.getString("name")+".";
                    final JSONArray children=value.getJSONArray("children");
                    for (int j=0;j<children.length();j++) {
                        final JSONObject child=children.getJSONObject(j);
                        final String key=literal(prefix+child.getString("name"));
                        if ("string".equals(child.getString("type"))) {
                            code.append("        this.strings.put("+key+","+literal(child.optString("value"))+");\n");
                            restore.append("        this.strings.remove("+key+");\n");
                        } else {
                            final double init="boolean".equals(child.getString("type")) ? (child.getBoolean("value")?1.0:0.0) : child.getDouble("value");
                            code.append("        this.numbers.put("+key+","+init+");\n");
                            restore.append("        this.numbers.remove("+key+");\n");
                        }
                    }
                    continue;
                }
                if ("string".equals(value.getString("type"))) {
                    final String key=literal(value.getString("name"));
                    final String id="text"+suffix+"_"+n;
                    code.append("        final boolean had").append(id).append("=this.strings.containsKey(").append(key).append(");\n")
                            .append("        final String ").append(id).append("=this.textValue(").append(key).append(");\n")
                            .append("        this.strings.put(").append(key).append(",").append(literal(value.optString("value",""))).append(");\n");
                    restore.append("        if (had").append(id).append(") { this.strings.put(").append(key).append(",").append(id)
                            .append("); } else { this.strings.remove(").append(key).append("); }\n");
                    continue;
                }
                final boolean bool="boolean".equals(value.getString("type"));
                if (!bool && !"number".equals(value.getString("type"))) { throw new IllegalArgumentException("Local "+value); }
                final String key=literal(value.getString("name"));
                final String id="local"+suffix+"_"+n;
                code.append("        final boolean had").append(id).append("=this.numbers.containsKey(").append(key).append(");\n")
                        .append("        final double ").append(id).append("=this.variable(").append(key).append(");\n")
                        .append("        this.numbers.put(").append(key).append(",").append(bool?(value.optBoolean("value",false)?1.0:0.0):value.optDouble("value",0)).append(");\n");
                restore.append("        if (had").append(id).append(") { this.numbers.put(").append(key).append(",").append(id)
                        .append("); } else { this.numbers.remove(").append(key).append("); }\n");
            }
        }
        if (objectState && eventType.endsWith("::ForEach") && !event.optString("loopIndexVariable").isEmpty()) {
            code.append("        this.numbers.put(").append(literal(event.getString("loopIndexVariable"))).append(",(double)")
                    .append(loopIndex).append("++);\n");
        }
        if (repeatCount && !event.optString("loopIndexVariable").isEmpty()) {
            code.append("        this.numbers.put("+literal(event.getString("loopIndexVariable"))+",(double)"+loopIndex+");\n");
        }
        int pending=0;
        final JSONArray actions=event.getJSONArray("actions");
        for (int i=0;i<actions.length();i++) {
            final JSONObject op=actions.getJSONObject(i);
            final String name=op.getJSONObject("type").getString("value");
            final JSONArray p=op.getJSONArray("parameters");
            final String owner=reference(p.getString(0));
            final String prompt="this.prompts.get("+literal(p.getString(0))+")";
            final String statement;
            if (name.startsWith("AirHockeyUI::")) {
                statement=GDScene3DHockey.action(name,p);
            } else if (generator.tweenLayout && name.startsWith("Tween::") && (name.contains("::AddObject") || name.contains("::AddTextObject"))) {
                statement=tween(name,p);
            } else if (generator.tweenText(p.getString(0)) && "TextContainerCapability::TextContainerBehavior::SetValue".equals(name)) {
                statement="this.tweens.text("+literal(p.getString(0))+","+textExpression(p.getString(3))+")";
            } else if (generator.heightMap(p.getString(0)) && ("SetX".equals(name) || "SetY".equals(name))) {
                statement="this.fields.move("+literal(p.getString(0))+","+name.equals("SetX")+","+literal(p.getString(1))+","+expression(p.getString(2))+")";
            } else if (generator.heightMap(p.getString(0)) && "ResizableCapability::ResizableBehavior::SetSize".equals(name)) {
                statement="this.fields.size("+literal(p.getString(0))+","+expression(p.getString(2))+","+expression(p.getString(3))+")";
            } else {
            switch (name) {
                case "Player::PlayerBehavior::SetInitialBombCapacity":
                case "Player::PlayerBehavior::SetInitialBombRange":
                    statement="this.bombs.configure("+literal(p.getString(0))+","+name.endsWith("Capacity")+",(int)("+expression(p.getString(3))+"))"; break;
                case "Player::PlayerBehavior::PutBomb":
                    statement="this.bombs.place("+owner+","+literal(p.getString(2))+")"; break;
                case "Player::PlayerBehavior::AllowToWalkOnBomb":
                    statement="this.bombs.allow("+owner+","+reference(p.getString(2))+")"; break;
                case "Player::PlayerBehavior::SeparateFromBomb":
                    statement="this.bombs.separate("+literal(p.getString(0))+")"; break;
                case "Bomb::BombBehavior::Explode":
                    statement="this.bombs.explode("+literal(p.getString(0))+","+literal(p.getString(2))+","+literal(p.getString(4))+","+literal(p.getString(5))+")"; break;
                case "Bomb::ExplodeByChainReaction":
                    statement="this.bombs.chain("+literal(p.getString(1))+","+literal(p.getString(3))+","+literal(p.getString(5))+","+literal(p.getString(6))+")"; break;
                case "Player::PlayerBehavior::SetIsDead":
                    statement="this.bombs.dead("+owner+","+!"no".equals(p.getString(2))+")"; break;
                case "Player::PlayerAnimator::PlayDeathAnimationFromExplosion":
                    statement="this.bombs.hide("+owner+","+reference(p.getString(4))+")"; break;
                case "Player::PlayerAnimator::PlayRespawnAnimation":
                    statement=owner+".visible=true"; break;
                case "Player::PlayerAnimator::UpdatePosition":
                    statement="this.bombs.follow("+owner+","+reference(p.getString(2))+")"; break;
                case "Respawn::Respawn::Respawn":
                    statement="this.bombs.respawn("+owner+")"; break;
                case "Player::PlayerBehavior::PickUpBonus":
                    statement="this.bombs.collect("+owner+","+reference(p.getString(2))+")"; break;
                case "Player::PlayerBehavior::GiveBackBonuses":
                    statement="this.bombs.resetPowers("+owner+","+literal(p.getString(2))+")"; break;
                case "Player::CreateBonus":
                    statement="this.bombs.bonus("+literal(p.getString(1))+","+expression(p.getString(2))+","+expression(p.getString(3))+",(int)("+expression(p.getString(4))+"))"; break;
                case "Sticker::Sticker::Stick":
                    if (generator.isEmitter(p.getString(0))) { statement="this.bombs.bindBurst("+literal(p.getString(0))+","+reference(p.getString(2))+")"; }
                    else { statement="this.bombs.attach("+owner+","+reference(p.getString(2))+")"; }
                    break;
                case "SetObjectVariableAsBoolean":
                    statement="this.tweens.flag("+literal(p.getString(0))+","+literal(p.getString(1))+","+Boolean.parseBoolean(p.getString(2))+")"; break;
                case "PushScene":
                    final String layoutName=p.getString(1);
                    statement="this.pushScene("+generator.layoutIndex(layoutName.substring(1,layoutName.length()-1))+")"; break;
                case "PopScene": statement="this.popScene()"; break;
                case "Background::CreateObjectOnCylinder":
                    statement="this.platformMotion.cylinder("+literal(p.getString(1))+",(int)("+expression(p.getString(4))+"),"
                        +expression(p.getString(5))+","+expression(p.getString(6))+","+expression(p.getString(7))+","
                        +expression(p.getString(8))+","+expression(p.getString(9))+","+expression(p.getString(10))+")"; break;
                case "Collectible::Collectible::Explode":
                    statement="this.platformMotion.explode("+literal(p.getString(0))+","+literal(p.getString(2))+")"; break;
                case "SteamPipe::PushCharacterUpward":
                    statement="this.controller("+reference(p.getString(1))+").steam("+literal(p.getString(5))+",seconds)"; break;
                case "Crab::Flatten":
                    statement="this.platformMotion.flatten("+reference(p.getString(1))+")"; break;
                case "Player::PushBack":
                    statement="this.controller("+reference(p.getString(1))+").pushBack("+reference(p.getString(3))+","+expression(p.getString(4))+","+expression(p.getString(5))+")"; break;
                case "ThirdPersonCamera::ThirdPersonCamera::MoveCameraCloser":
                    statement="this.platformMotion.avoidOcclusion("+owner+")"; break;
                case "BuiltinExternalLayouts::CreateObjectsFromExternalLayout":
                    if (generator.preplaced(op)) { continue; }
                    if (generator.dynamicLayouts) {
                        final String x=p.getString(2);
                        final String y=p.getString(3);
                        if (x.endsWith(".X()") && y.equals(x.substring(0,x.length()-4)+".Y()")) {
                            statement="this.placements.insertAt("+textExpression(p.getString(1))+","+reference(x.substring(0,x.length()-4))+")";
                        } else {
                            statement="this.placements.insert("+textExpression(p.getString(1))+","+expression(x)+","+expression(y)+")";
                        }
                        break;
                    }
                    if (!event.getJSONArray("conditions").toString().contains("SystemInfo::HasTouchScreen")) { throw new IllegalArgumentException(name); }
                    // The SWT renderer has no touchscreen and this branch cannot run.
                    continue;
                case "SceneBackground":
                    statement="this.background="+generator.lightingType+".color("+expression(p.getString(1))+")"; break;
                case "PanelSpriteSlider::PanelSpriteSlider::Activate":
                    statement="this.widgets.activateSlider("+literal(p.getString(0))+","+"yes".equals(p.optString(1))+")"; break;
                case "SwipeGesture::SetLayer":
                case "SwipeGesture::EnableSwipeDetection":
                    statement=GDScene3DFrameCode.swipeAction(name,p); break;
                case "ReadNumberFromStorage": case "ReadStringFromStorage":
                case "EcrireFichierExp": case "EcrireFichierTxt": case "JSONToVariableStructure2":
                    statement=generator.storageAction(name,p); break;
                case "SetGlobalVolume": case "PanelSpriteSlider::PanelSpriteSlider::SetValue":
                    statement=GDScene3DFrameCode.valueAction(name,p); break;
                case "PlayerAuthentication::DisplayAuthenticationBanner": case "PlayerAuthentication::OpenAuthenticationWindow":
                case "LeaderboardDialog::LeaderboardDialog::SetScore": case "LeaderboardDialog::LeaderboardDialog::SetDefaultPlayerName":
                case "Multiplayer::OpenGameLobbies": case "Multiplayer::MultiplayerObjectBehavior::TakeObjectOwnership":
                case "PlayerAuthentication::HideAuthenticationBanner": case "Leaderboards::DisplayLeaderboard":
                case "Leaderboards::SaveConnectedPlayerScore":
                    statement=GDScene3DFrameCode.unavailable(name,p); break;
                case "PanelSpriteButton::PanelSpriteButton::SetLabelText":
                    statement="this.labels.get("+literal(p.getString(0))+").update("+textExpression(p.getString(1))+")"; break;
                case "PanelSpriteButton::PanelSpriteButton::SetLabelTextOp":
                    statement=GDScene3DFrameCode.setPanelText(p); break;
                case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl":
                    statement="this.stick("+literal(p.getString(0))+").enabled="+("yes".equals(p.getString(1))); break;
                case "InteractPrompt::WorldAnchor::ClearAnchor":
                    statement=prompt+".clear()"; break;
                case "InteractPrompt::WorldAnchor::ShowAt3DPosition":
                    statement=prompt+".anchor("+expression(p.getString(2))+","+expression(p.getString(3))+","+expression(p.getString(4))+","+textExpression(p.getString(6))+",seconds)"; break;
                case "InteractPrompt::InteractPrompt::ShowPrompt":
                    statement=prompt+".show("+textExpression(p.getString(1))+",false,seconds)"; break;
                case "InteractPrompt::InteractPrompt::SetKey":
                    statement=prompt+".key="+textExpression(p.getString(1))+"; "+prompt+".keyLabel="+textExpression(p.getString(2)); break;
                case "InteractPrompt::InteractPrompt::SetGamepadButton":
                    statement=prompt+".gamepad="+textExpression(p.getString(1))+"; "+prompt+".gamepadLabel="+textExpression(p.getString(2)); break;
                case "InteractPrompt::InteractPrompt::SetHoldDuration":
                    statement=prompt+".duration="+expression(p.getString(1)); break;
                case "InteractPrompt::InteractPrompt::SetDisabled":
                    statement=prompt+".disabled="+("yes".equals(p.getString(1)))+"; "+prompt+".disabledReason="+textExpression(p.getString(2)); break;
                case "Scene3D::Base3DBehavior::SetDepth":
                    if (!generator.heightMap(p.getString(0)) || !"=".equals(p.getString(2))) { throw new IllegalArgumentException(op.toString()); }
                    statement="this.fields.depth("+literal(p.getString(0))+","+expression(p.getString(3))+")"; break;
                case "EndlessTerrain::UpdateTerrain": statement="this.fields.update("+literal(p.getString(1))+")"; break;
                case "EndlessTerrain::MoveTerrainBorders": statement="this.fields.borders("+literal(p.getString(1))+","+expression(p.getString(2))+")"; break;
                case "HeightMap3D::HeightMap3D::ForceUpdate": statement="this.fields.refresh("+literal(p.getString(0))+")"; break;
                case "ObjectVariablePush2":
                    statement="this.records.push("+owner+","+literal(p.getString(1))+","+literal(p.getString(2))+")"; break;
                case "ObjectVariableRemoveAt":
                    statement="this.records.remove("+owner+","+literal(p.getString(1))+",(int)("+expression(p.getString(2))+"))"; break;
                case "LinkedObjects::LinkObjects":
                    final String link="this.widgets.link("+reference(p.getString(1))+","+reference(p.getString(2))+")";
                    statement=generator.dynamicLayouts ? "if (this.count("+literal(p.getString(1))+")>0 && this.count("+literal(p.getString(2))+")>0) { "+link+"; }" : link;
                    break;
                case "Health::Health::Hit":
                    statement=owner+".hit("+expression(p.getString(2))+",this.timeFromStart(),"+"yes".equals(p.optString(3))+")"; break;
                case "AnimatableCapability::AnimatableBehavior::SetSpeedScale":
                    if (!"=".equals(p.getString(2))) { throw new IllegalArgumentException(name); }
                    statement=owner+".clipSpeed("+expression(p.getString(3))+",this.timeFromStart())"; break;
                case "BoidsMovement::BoidsMovement::AvoidObject":
                case "BoidsMovement::BoidsMovement::MoveToObject":
                    statement=owner+".steer("+reference(p.getString(2))+","+expression(p.getString(3))+","
                            +(name.endsWith("AvoidObject")?expression(p.getString(4)):"0")+")"; break;
                case "RollingCounter::RollingCounter::SetValue":
                    statement="this.labels.get("+literal(p.getString(0))+").update(this.displayNumber("+expression(p.getString(3))+"))"; break;
                case "ClampCamera":
                    statement="this.clampCamera("+expression(p.getString(1))+","+expression(p.getString(2))+","+expression(p.getString(3))+","+expression(p.getString(4))+")"; break;
                case "Tween3D::Tween3D::TweenTint":
                    statement="this.tweens.modelTint("+owner+","+owner+".tint,"+expression(p.getString(2))+","+textExpression(p.getString(3))
                            +","+expression(p.getString(5))+","+expression(p.getString(4))+")"; break;
                case "Health::Health::Heal":
                    statement=owner+".heal("+expression(p.getString(2))+")"; break;
                case "Health::Health::SetMaxHealthOp":
                    statement=numericAssignment(owner+".maxHealth",p,2)+"; "+owner+".heal(0)"; break;
                case "TopDownMovementBehavior::MaxSpeed": statement=numericAssignment(owner+".maximum",p,2); break;
                case "TopDownMovementBehavior::AngularMaxSpeed": statement=numericAssignment(owner+".angularMaximum",p,2); break;
                case "TopDownMovementBehavior::TopDownMovementBehavior::SetVelocityY": statement=numericAssignment(owner+".vy",p,2); break;
                case "TopDownMovementBehavior::IgnoreDefaultControls": statement=owner+".ignoreControls="+"yes".equals(p.getString(2)); break;
                case "TopDownMovementBehavior::SimulateStick":
                    statement=owner+".stickInput("+expression(p.getString(2))+","+expression(p.getString(3))+")"; break;
                case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue":
                    statement=owner+".variables.put(\"Maximum\",(double)("+expression(p.getString(2))+"))"; break;
                case "TiledUnitsBar::TiledUnitsBar::SetValue":
                case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue":
                    if (!"=".equals(p.getString(1)) && !"+".equals(p.getString(1)) && !"-".equals(p.getString(1))) {
                        throw new IllegalArgumentException("Unsupported bar operator "+p);
                    }
                    statement="this.widgets.set("+owner+","+("=".equals(p.getString(1)) ? "" : owner+".variables.get(\"Value\")"+p.getString(1))
                            +"("+expression(p.getString(2))+"))"; break;
                case "Tween::TweenBehavior::AddObjectVariableTween3":
                    if (!"\"linear\"".equals(p.getString(5))) { throw new IllegalArgumentException(name); }
                    statement=owner+".animateValue("+expression(p.getString(2))+","+literal(p.getString(3))+","+expression(p.getString(4))+","+expression(p.getString(6))+")";
                    break;
                case "Tween::StopTween":
                    statement=owner+".stopValue("+expression(p.getString(2))+","+"yes".equals(p.getString(3))+")"; break;
                case "PanelSpriteButton::PanelSpriteButton::Activate":
                    statement="this.activatePanel("+literal(p.getString(0))+","+"yes".equals(p.getString(1))+")"; break;
                case "Scene3D::TurnCameraTowardObject":
                    statement="this.aimAt("+literal(p.getString(1))+")"; break;
                case "Scene3D::TurnCameraTowardPosition":
                    statement="{ final double dx="+expression(p.getString(1))+"-this.cameraX; final double dy="+expression(p.getString(2))
                            +"-this.cameraY; this.yaw=Math.atan2(dy,dx); this.pitch=Math.atan2(this.cameraZ-("+expression(p.getString(3))
                            +"),Math.hypot(dx,dy)); }"; break;
                case "Physics3D::Physics3DBehavior::SetGravityScale":
                    if (!"=".equals(p.getString(2)) || !"0".equals(p.getString(3))) { throw new IllegalArgumentException(op.toString()); }
                    statement=owner+".bodyGravity=0"; break;
                case "ResizableCapability::ResizableBehavior::SetHeight":
                case "ResizableCapability::ResizableBehavior::SetWidth":
                    statement=numericAssignment(owner+(name.endsWith("Height")?".height":".width"),p,2); break;
                case "Scene3D::Cube3DObject::SetFaceResource":
                    if (!"\"front\"".equals(p.getString(1))) { throw new IllegalArgumentException(name); }
                    final String texture=generator.asset(p.getString(2));
                    generator.faceTexture(texture);
                    statement=owner+".frontTexture="+texture; break;
                case "RemoveObjectTimer":
                    statement=owner+".clocks.remove("+expression(p.getString(1))+")"; break;
                case "Physics3D::Physics3DBehavior::SetLinearVelocityX":
                case "Physics3D::Physics3DBehavior::SetLinearVelocityY":
                case "Physics3D::Physics3DBehavior::SetLinearVelocityZ":
                case "Physics3D::Physics3DBehavior::SetAngularVelocityX":
                case "Physics3D::Physics3DBehavior::SetAngularVelocityY":
                case "Physics3D::Physics3DBehavior::SetAngularVelocityZ":
                    final boolean angular=name.contains("Angular");
                    final int axis="XYZ".indexOf(name.charAt(name.length()-1));
                    final String operator=p.getString(2);
                    final String current=angular ? owner+".spin["+axis+"]" : axis==0 ? owner+".vx" : axis==1 ? owner+".vy" : "(-"+owner+".falling)";
                    if (operator.length()!=1 || "=+-*/".indexOf(operator)<0) { throw new IllegalArgumentException(op.toString()); }
                    statement="this.spheres.velocity("+owner+","+angular+","+axis+","+("=".equals(operator)?"":current+operator)
                            +"("+expression(p.getString(3))+"))";
                    break;
                case "Light3D::PointLight3D::SetIntensity":
                case "Light3D::SpotLight3D::SetIntensity":
                    if (!"=".equals(p.getString(1))) { throw new IllegalArgumentException(op.toString()); }
                    statement="this.intensity("+literal(p.getString(0))+","+expression(p.getString(2))+")";
                    break;
                case "ResetObjectTimer":
                    statement="this.restartClock("+literal(p.getString(0))+","+expression(p.getString(1))+")";
                    break;
                case "ShakeObject3D::ShakeModel3D::StartShaking":
                    statement=owner+".shakeUntil="+("0".equals(p.getString(2))?"Double.POSITIVE_INFINITY":"this.timeFromStart()+"+expression(p.getString(2)));
                    break;
                case "EnableLayerEffect":
                    statement="this.effect("+expression(p.getString(2))+","+"yes".equals(p.getString(3))+")"; break;
                case "FirstPersonCamera::LookFrom3DObjectEyes":
                    statement="this.camera("+reference(p.getString(1))+")"; break;
                case "SetBooleanVariable":
                    final String flag=memberKey(p.getString(0));
                    final String state="Toggle".equals(p.getString(1)) ? "(this.variable("+flag+")==0?1.0:0.0)"
                            : Boolean.parseBoolean(p.getString(1))?"1.0":"0.0";
                    statement="this.numbers.put("+flag+","+state+")";
                    break;
                case "SetFullScreen":
                    statement="this.fullscreen="+"yes".equals(p.getString(1));
                    break;
                case "Physics3D::PhysicsCharacter3D::SimulateForwardKey":
                case "Physics3D::PhysicsCharacter3D::SimulateBackwardKey":
                case "Physics3D::PhysicsCharacter3D::SimulateLeftKey":
                case "Physics3D::PhysicsCharacter3D::SimulateRightKey":
                case "Physics3D::PhysicsCharacter3D::SimulateJumpKey":
                    final String control=name.substring(name.lastIndexOf("::Simulate")+10,name.length()-3);
                    statement=owner+".simulated.add("+literal(control)+")";
                    break;
                case "Physics3D::PhysicsCharacter3D::SetForwardSpeedMax":
                    statement=numericAssignment("this.controller("+owner+").forwardMax",p,2); break;
                case "Physics3D::PhysicsCharacter3D::FallingSpeedMax":
                    statement=numericAssignment("this.controller("+owner+").fallLimit",p,2); break;
                case "Physics3D::PhysicsCharacter3D::SetJumpSpeed":
                    statement=numericAssignment("this.controller("+owner+").jumpSpeed",p,2); break;
                case "Physics3D::PhysicsCharacter3D::SetCanJump":
                    statement="this.controller("+owner+").allowJump()"; break;
                case "LanePlatformer::LaneCharacter::MoveLeft":
                case "LanePlatformer::LaneCharacter::MoveRight":
                    statement="this.controller("+owner+").moveLane("+(name.endsWith("MoveRight") ? 1 : -1)+")";
                    break;
                case "Physics3D::Physics3DBehavior::SetBodyType":
                    if (!"\"Dynamic\"".equals(p.getString(2))) { throw new IllegalArgumentException(op.toString()); }
                    statement=owner+".pushable=true; "+owner+".collider=true"; break;
                case "Physics3D::Physics3DBehavior::SetFixedRotation":
                    statement=owner+".fixedRotation="+"yes".equals(p.getString(2)); break;
                case "TankConfiguration::CombinedTank::SetTopRotation":
                case "TankConfiguration::CombinedTank::SetCannonAngle":
                    if (!"+".equals(p.getString(1)) && !"-".equals(p.getString(1)) && !"=".equals(p.getString(1))) {
                        throw new IllegalArgumentException(op.toString());
                    }
                    statement=owner+".turrets.get(0).adjust("+name.endsWith("SetCannonAngle")+","+literal(p.getString(1))+","+expression(p.getString(2))+")";
                    break;
                case "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked":
                    statement="this.tool("+literal(p.getString(0))+","+literal("yes".equals(p.getString(1)) ? "Checked" : "None")+")";
                    break;
                case "Physics3D::PhysicsCar3D::SimulateForwardKey":
                case "Physics3D::PhysicsCar3D::SimulateBackwardKey":
                    statement=owner+".carControllers.get(0).simulate(true,"+(name.endsWith("ForwardKey") ? "1" : "-1")+")";
                    break;
                case "OpacityCapability::OpacityBehavior::SetValue":
                    if (!"=".equals(p.getString(2))) { throw new IllegalArgumentException(op.toString()); }
                    statement="this.opacity("+literal(p.getString(0))+","+expression(p.getString(3))+")"; break;
                case "Physics3D::PhysicsCar3D::SimulateSteeringStick":
                case "Physics3D::PhysicsCar3D::SimulateAcceleratorStick":
                    statement=owner+".carControllers.get(0).simulate("+name.endsWith("AcceleratorStick")+","+expression(p.getString(2))+")";
                    break;
                case "PickAllInstances":
                    final String allName=literal(p.getString(1));
                    final String keep="prior"+suffix+"_"+i;
                    code.append("        final "+GDScene3DFrameCode.ACTOR_TYPE+" "+keep+"=this.selection.get("+allName+");\n");
                    restore.insert(0,"        if ("+keep+"!=null) { this.selection.put("+allName+","+keep+"); } else { this.selection.remove("+allName+"); }\n");
                    statement="this.events.all("+allName+")"; break;
                case "CameraShake::SetLayerZoomAmplitude":
                    statement="this.setZoomShake("+(p.optString(2).isEmpty()?literal(""):expression(p.getString(2)))+","+expression(p.getString(1))+")";
                    break;
                case "Physics3D::Physics3DBehavior::ApplyImpulseAtCenter":
                    statement="this.launchImpulse("+owner+","+expression(p.getString(2))+","+expression(p.getString(3))+","+expression(p.getString(4))+")";
                    break;
                case "Physics3D::Physics3DBehavior::ApplyImpulseTowardPosition":
                    statement="this.impulseToward("+owner+","+expression(p.getString(2))+","+expression(p.getString(3))+","+expression(p.getString(4))+","+expression(p.getString(5))+")";
                    break;
                case "Physics3D::Physics3DBehavior::ApplyImpulse":
                    statement="this.impulse("+owner+","+expression(p.getString(2))+","+expression(p.getString(3))+","
                            +expression(p.getString(4))+","+expression(p.getString(5))+","+expression(p.getString(6))+","+expression(p.getString(7))+")";
                    break;
                case "PlatformBehavior::SimulateRightKey": statement=owner+".wantsRight=true"; break;
                case "PlatformBehavior::SimulateJumpKey": statement=owner+".wantsJump=true"; break;
                case "CameraShake3D::ShakeCamera":
                    statement="this.shakeAmplitude=1; this.shakeFrequency=60; this.shakeUntil=this.timeFromStart()+"+expression(p.getString(1));
                    break;
                case "CameraShake3D::StopShaking":
                    statement="this.shakeUntil=this.timeFromStart()"; break;
                case "SetCenter":
                    statement="this.setCenter("+literal(p.getString(0))+","+expression(p.getString(2))+","+expression(p.getString(4))+")";
                    break;
                case "ChangeTimeScale": statement="this.clockScale="+expression(p.getString(1)); break;
                case "CameraShake::ShakeCamera": statement="this.shakeUntil=this.timeFromStart()+"+expression(p.getString(1)); break;
                case "ShakeObject3D::ShakeModel3D::Shake": statement=owner+".shakeUntil=this.timeFromStart()+"+expression(p.getString(2)); break;
                case "Wait":
                    if (i+1>=actions.length() || !"Scene".equals(actions.getJSONObject(i+1).getJSONObject("type").getString("value"))
                            || !"CurrentSceneName()".equals(actions.getJSONObject(i+1).getJSONArray("parameters").getString(1))) {
                        code.append("            this.delay(").append(expression(p.getString(0))).append(",() -> {\n");
                        pending++;
                        continue;
                    }
                    statement="this.restartAfter("+expression(p.getString(0))+")";
                    i++;
                    break;
                case "Terrain3D::Terrain3D::PutOnGround":
                    statement="this.placeOnGround("+literal(p.getString(0))+","+literal(p.getString(1))+")";
                    break;
                case "MettreY":
                case "SetY":
                    if (generator.hockeyControls && "UI_Scoreboard".equals(p.getString(0)) && "=".equals(p.getString(1))) {
                        statement="this.moveControl(\"UI_Scoreboard#\",this.labels.values(),\"$scoreboardY\","+expression(p.getString(2))+",false)";
                    } else if ("=".equals(p.getString(1))) { statement=owner+".y="+expression(p.getString(2)); }
                    else { statement=translate(p,false,active); }
                    break;
                case "SetCenterX":
                    if (!"=".equals(p.getString(1))) { throw new IllegalArgumentException(name); }
                    statement="this.centerLabel("+literal(p.getString(0))+","+expression(p.getString(2))+")"; break;
                case "CenterCameraOnObject":
                    statement="this.centerOverlay("+literal(p.getString(1))+")"; break;
                case "Tween::TweenBehavior::AddObjectAngleTween2":
                    statement=owner+".turn("+expression(p.getString(3))+","+expression(p.getString(5))+",this.timeFromStart())"; break;
                case "Tween::AddObjectPositionZTween2":
                    statement="for (final "+GDScene3DFrameCode.ACTOR_TYPE+" targetZ : this.matching("+literal(p.getString(0))+")) { "
                            +"targetZ.tweenZ("+expression(p.getString(3))+","+expression(p.getString(4)).replace(owner+".","targetZ.")+","
                            +expression(p.getString(5))+","+expression(p.getString(6))+"); }"; break;
                case "Tween::TweenBehavior::AddObjectPositionYTween2":
                    final String origin=p.getString(0)+".Y()";
                    final String destination=p.getString(3).trim();
                    if (!destination.startsWith(origin) || !"\"linear\"".equals(p.getString(4))) {
                        throw new IllegalArgumentException("Unsupported floating label tween "+p);
                    }
                    statement="this.floatBy("+literal(p.getString(0))+","+expression("0"+destination.substring(origin.length()))+","
                            +expression(p.getString(5))+")"; break;
                case "Tween::TweenBehavior::AddObjectOpacityTween2":
                    statement="this.fadeText("+literal(p.getString(0))+","+expression(p.getString(5))+")"; break;
                case "ShakeObject::ShakeObject_PositionAngle::ShakeObject_PositionAngle":
                case "ShakeObject::ShakeObject_PositionAngleScale::ShakeObject_PositionAngleScale":
                    statement="this.shakeOverlay("+literal(p.getString(0))+","+expression(p.getString(2))+","+expression(p.getString(3))+","+expression(p.getString(4))+")"; break;
                case "AddForceXY":
                    if (!"1".equals(p.getString(3))) { throw new IllegalArgumentException(name); }
                    statement="for (final "+GDScene3DFrameCode.ACTOR_TYPE+" unit : this.matching("+literal(p.getString(0))+")) { unit.persistentX+="+expression(p.getString(1))
                            +"; unit.persistentY+="+expression(p.getString(2))+"; }"; break;
                case "MettreX":
                case "SetX":
                    if ("=".equals(p.getString(1))) { statement="this.setX("+literal(p.getString(0))+","+expression(p.getString(2))+")"; }
                    else { statement=translate(p,true,active); }
                    break;
                case "TiledSpriteObject::XOffset": statement="this.backgroundOffset="+expression(p.getString(2)); break;
                case "Toolbar::Toolbar::SetSelectedTool":
                    statement="this.tool("+literal(p.getString(0))+","+expression(p.getString(2))+")";
                    break;
                case "ShowCursor": case "HideCursor": statement="this.pointerLocked="+name.equals("HideCursor"); break;
                case "LoadObjectAssets": continue; // Static scene assets and every template load before the first frame.
                case "Hide": case "Show":
                    if (generator.hockeyControls && p.getString(0).equals("UI_CountryTile")) {
                        statement=GDScene3DHockey.tiles(name.equals("Show"));
                    } else if (generator.hockeyControls && "Show".equals(name) && p.getString(0).endsWith("Flag")) {
                        statement="this.numbers.remove("+literal("$hidden."+p.getString(0))+"); this.controlFrame("+literal(p.getString(0))+",this.textValue("+literal("$frame."+p.getString(0))+"))";
                    } else { statement="this.visible("+literal(p.getString(0))+","+name.equals("Show")+")"; }
                    break;
                case "ToggleSceneVariableAsBoolean":
                    statement="this.numbers.put("+literal(p.getString(0))+",this.variable("+literal(p.getString(0))+")==0?1.0:0.0)";
                    break;
                case "SetSceneVariableAsBoolean":
                    statement="this.numbers.put("+literal(p.getString(0))+","+(Boolean.parseBoolean(p.getString(1))?"1.0":"0.0")+")";
                    break;
                case "ModVarObjetTxt":
                    if (!"=".equals(p.getString(2))) { throw new IllegalArgumentException(name); }
                    statement="this.events.text("+literal(p.getString(0))+","+literal(p.getString(1))+","+expression(p.getString(3))+")";
                    break;
                case "Scene3D::Cube3DObject::SetFaceVisibility":
                    if (!"\"front\"".equals(p.getString(1))) { throw new IllegalArgumentException(op.toString()); }
                    statement=owner+".visible="+"yes".equals(p.getString(2)); break;
                case "Scene3D::Cube3DObject::SetRotationY": statement=owner+".rotationY="+expression(p.getString(2)); break;
                case "SetAngle":
                    if (generator.isEmitter(p.getString(0))) {
                        statement=numericAssignment("this.emitters.get("+literal(p.getString(0))+").angle",p,1); break;
                    }
                    if (!"-".equals(p.getString(1)) && !"+".equals(p.getString(1)) && !"=".equals(p.getString(1))) { throw new IllegalArgumentException(name); }
                    statement=owner+".angle"+(p.getString(1).equals("=")?"=":p.getString(1)+"=")+expression(p.getString(2)); break;
                case "RotateTowardAngle":
                    statement="0".equals(p.getString(2)) ? owner+".angle=(("+expression(p.getString(1))+")%360+360)%360"
                            : owner+".turnToward("+expression(p.getString(1))+","+expression(p.getString(2))+",seconds)"; break;
                case "PutAroundObject":
                    statement="this.around("+literal(p.getString(0))+","+reference(p.getString(1))+","
                            +expression(p.getString(2))+","+expression(p.getString(3))+")"; break;
                case "SetCameraCenterX": statement="this.cameraX="+expression(p.getString(2)); break;
                case "SetCameraCenterY": statement="this.cameraY="+expression(p.getString(2)); break;
                case "Scene3D::SetCameraZ": statement=numericAssignment("this.cameraZ",p,1); break;
                case "Scene3D::SetCameraFov": statement=numericAssignment("this.fov",p,1); break;
                case "Scene3D::SetCameraRotationX": statement="this.pitch=Math.toRadians(90-("+expression(p.getString(2))+"))"; break;
                case "Scene3D::SetCameraRotationY": statement=numericAssignment("this.cameraRoll",p,1); break;
                case "SetCameraAngle": statement="this.yaw=Math.toRadians(("+expression(p.getString(2))+")-90)"; break;
                case "SetLayerEffectParameter":
                    if (!"\"density\"".equals(p.getString(3))) { throw new IllegalArgumentException(op.toString()); }
                    statement="this.fogDensity="+expression(p.getString(4)); break;
                case "Tween::TweenCameraPosition":
                    statement="this.events.tween("+expression(p.getString(1))+",\"@x\","+sceneValue(p.getString(2))+","+expression(p.getString(5))+");\n"
                            +"        this.events.tween("+expression(p.getString(1))+"+\".Y\",\"@y\","+sceneValue(p.getString(3))+","+expression(p.getString(5))+")"; break;
                case "Tween::TweenCameraRotation":
                    statement="this.events.tween("+expression(p.getString(1))+",\"@angle\","+expression(p.getString(2))+","+expression(p.getString(4))+")"; break;
                case "Tween::TweenSceneVariableNumber2":
                    statement="this.events.tween("+expression(p.getString(1))+","+literal(p.getString(2))+","+sceneValue(p.getString(3))+","+expression(p.getString(4))+")"; break;
                case "Scene":
                    if (p.getString(1).equals("CurrentSceneName()") || p.getString(1).equals(literal(generator.layoutName()))) {
                        statement=generator.dynamicLayouts ? "this.pendingScene=this.layout" : "this.restartAfter(0)";
                    } else {
                        final String scene=p.getString(1);
                        if (!scene.startsWith("\"") || !scene.endsWith("\"")) { throw new IllegalArgumentException("Dynamic scene "+scene); }
                        statement="this.pendingScene="+generator.layoutIndex(scene.substring(1,scene.length()-1));
                    }
                    break;
                case "TiledSpriteObject::YOffset": statement="this.backgroundY="+expression(p.getString(2)); break;
                case "ModVarScene":
                case "SetNumberVariable":
                    final String variable=key(p.getString(0));
                    final String operation=p.getString(1);
                    if (operation.length()!=1 || "=+-*/".indexOf(operation)<0) { throw new IllegalArgumentException(op.toString()); }
                    statement="this.numbers.put("+variable+",(double)("+(!operation.equals("=")?"this.variable("+variable+")"+operation:"")
                            +"("+expression(p.getString(2))+")))";
                    break;
                case "TextContainerCapability::TextContainerBehavior::SetValue":
                    if ("+".equals(p.getString(2)) && !generator.overlayTemplate(p.getString(0))) {
                        final String label=literal(p.getString(0));
                        statement="this.labels.get("+label+").update(this.labelText("+label+")+"+textExpression(p.getString(3))+")";
                        break;
                    }
                    if (!"=".equals(p.getString(2))) { throw new IllegalArgumentException(name); }
                    if (generator.overlayTemplate(p.getString(0))) {
                        statement=generator.widgetLayout() ? "this.widgets.text("+owner+","+textExpression(p.getString(3))+")"
                                : "this.overlays.value("+literal(p.getString(0))+","+textExpression(p.getString(3))+")";
                    } else { statement="this.labels.get("+literal(p.getString(0))+").update("+textExpression(p.getString(3))+")"; }
                    break;
                case "TextObject::ChangeColor":
                    statement="this.labels.get("+literal(p.getString(0))+").setColor("+textExpression(p.getString(1))+")"; break;
                case "TextObject::Text::SetFontSize":
                    if (!"=".equals(p.getString(1))) { throw new IllegalArgumentException(name); }
                    statement="this.labels.get("+literal(p.getString(0))+").setFontSize("+expression(p.getString(2))+")"; break;
                case "ThirdPersonCamera::LookFromDistanceAtPosition":
                case "ThirdPersonCamera::LookFromDistanceAtPosition3D": statement=orbit(p); break;
                case "ZoomCamera":
                    statement="this.backgroundZoom="+expression(p.getString(1)); break;
                case "SetGameResolutionResizeMode":
                    statement="this.resizeMode="+textExpression(p.getString(1)); break;
                case "SetAdaptGameResolutionAtRuntime":
                    statement="this.adaptResolution="+"yes".equals(p.optString(1)); break;
                case "GridJump3D::GridJump3D::JumpAtSnappedAngle":
                    statement=owner+".jumpGrid("+expression(p.getString(2))+",this.timeFromStart())"; break;
                case "GridJump3D::GridJump3D::Rotate":
                    statement=owner+".turn(Math.round(("+expression(p.getString(2))+")/90.0)*90.0,"+owner+".gridRotation,this.timeFromStart())"; break;
                case "MousePointerLock::RequestPointerLock": statement="this.pointerLocked=true"; break;
                case "MousePointerLock::ExitPointerLock": statement="this.pointerLocked=false"; break;
                case "RemoveTimer": statement="this.removeTimer("+expression(p.getString(1))+")"; break;
                case "ResetTimer": statement="this.resetTimer("+expression(p.getString(1))+")"; break;
                case "HexagonalGrid::SnapObjectToFlatToppedHexagonalGrid":
                    statement="this.snapHex("+literal(p.getString(1))+","+expression(p.getString(2))+","+expression(p.getString(3))
                            +","+expression(p.getString(4))+","+expression(p.getString(5))+")";
                    break;
                case "SeparateFromObjects":
                    statement="this.separate("+literal(p.getString(0))+","+literal(p.getString(1))+")";
                    break;
                case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress":
                    statement="this.teleport("+literal(p.getString(0))+")"; break;
                case "RTSUnitSelection::RTSUnitSelection":
                    if (!"Left".equals(p.getString(7))) { throw new IllegalArgumentException(op.toString()); }
                    statement="this.selectUnits("+literal(p.getString(1))+","+literal(p.getString(5))+","+literal(p.getString(6))+")"; break;
                case "ResizableCapability::ResizableBehavior::SetSize":
                    statement=owner+".resize("+expression(p.getString(2))+","+expression(p.getString(3))+")"; break;
                case "Tween3D::SetTint":
                    statement=reference(p.getString(1))+".tint="+(Boolean.getBoolean("gd.scene3d.web") ? "GDWebScene" : Boolean.getBoolean("gd.scene3d.android") ? "GDGlesScene" : "GDLighting3D")+".color("+expression(p.getString(3))+")"; break;
                case "ScalableCapability::ScalableBehavior::SetValue":
                    if (!"=".equals(p.getString(2))) { throw new IllegalArgumentException(op.toString()); }
                    statement=owner+".scaleTo("+expression(p.getString(3))+",false)"; break;
                case "Tween::TweenBehavior::AddObjectScaleTween3":
                    if (!"\"easeInSine\"".equals(p.getString(4))) { throw new IllegalArgumentException(op.toString()); }
                    statement=owner+".animateScale("+expression(p.getString(2))+","+expression(p.getString(3))+","+expression(p.getString(5))+","+"yes".equals(p.getString(7))+")"; break;
                case "Tween::RemoveTween":
                    statement=owner+".removeTween("+expression(p.getString(2))+")"; break;
                case "SetBooleanObjectVariable":
                    statement="this.flag("+literal(p.getString(0))+","+literal(p.getString(1))+","+Boolean.parseBoolean(p.getString(2))+")"; break;
                case "SetStringObjectVariable":
                    if (!"=".equals(p.getString(2))) { throw new IllegalArgumentException(name); }
                    statement=owner+".strings.put("+literal(p.getString(1))+","+textExpression(p.getString(3))+")"; break;
                case "NavMeshPathfinding::NavMeshCharacterBehavior::SetMaxSpeed":
                    if (!"=".equals(p.getString(2))) { throw new IllegalArgumentException(op.toString()); }
                    statement="this.navigator("+owner+").speedLimit("+expression(p.getString(3))+")"; break;
                case "NavMeshPathfinding::MoveTo":
                    statement="this.navigator("+owner+").destination("+expression(p.getString(2))+","+expression(p.getString(3))+","+expression(p.getString(4))+")"; break;
                case "PathfindingBehavior::SetDestination":
                    statement="this.navigator("+literal(p.getString(0))+").destination("+expression(p.getString(3))+","+expression(p.getString(4))+")"; break;
                case "Physics3D::Physics3DBehavior::ApplyForceTowardPosition":
                    statement="this.forceToward("+owner+","+expression(p.getString(2))+","+expression(p.getString(3))+","
                            +expression(p.getString(4))+","+expression(p.getString(5))+",seconds)"; break;
                case "AddForceTowardObject":
                    if (!p.optString(3).isEmpty() && !"0".equals(p.getString(3)) && !"1".equals(p.getString(3))) {
                        throw new IllegalArgumentException("Unsupported force duration");
                    }
                    statement="this.moveTowardObject("+literal(p.getString(0))+","+literal(p.getString(1))+","+expression(p.getString(2))+","
                            +"1".equals(p.optString(3))+","+active.equals(p.getString(0))+",seconds)"; break;
                case "RotateTowardPosition":
                    if (!"0".equals(p.getString(3))) { throw new IllegalArgumentException(name); }
                    statement="this.facePosition("+literal(p.getString(0))+","+expression(p.getString(1))+","+expression(p.getString(2))+","
                            +active.equals(p.getString(0))+")"; break;
                case "SetStringVariable":
                    statement="this.strings.put("+key(p.getString(0))+","+textExpression(p.getString(2))+")"; break;
                case "AnimatableCapability::AnimatableBehavior::SetName":
                    if (generator.hockeyControls && p.getString(0).endsWith("Flag")) {
                        statement="this.controlFrame("+literal(p.getString(0))+","+textExpression(p.getString(3))+")";
                    } else if (generator.overlayTemplate(p.getString(0))) {
                        statement="this.overlays.value("+literal(p.getString(0))+","+textExpression(p.getString(3))+")";
                    } else {
                        statement=owner+".playClip("+textExpression(p.getString(3))+",this.timeFromStart())";
                    }
                    break;
                case "ActivateBehavior":
                    if ("AirControl3D".equals(p.getString(1)) || p.getString(1).startsWith("PhysicsCar3D")) {
                        final String config;
                        switch (p.getString(1)) {
                            case "AirControl3D": config="airControl"; break;
                            case "PhysicsCar3DGamepadMapper": config="gamepadEnabled"; break;
                            case "PhysicsCar3DKeyboardMapper": config="keyboardEnabled"; break;
                            case "PhysicsCar3DMultitouchMapper": config="touchEnabled"; break;
                            default: throw new IllegalArgumentException(op.toString());
                        }
                        statement=owner+".carControllers.get(0)."+config+"="+"yes".equals(p.getString(2)); break;
                    }
                    if ("BoidsMovement".equals(p.getString(1))) {
                        statement=owner+".boidEnabled="+"yes".equals(p.getString(2)); break;
                    }
                    if ("Anchor".equals(p.getString(1))) {
                        statement=owner+".anchorEnabled="+"yes".equals(p.getString(2)); break;
                    }
                    if ("SmoothCamera".equals(p.getString(1))) {
                        statement=owner+".smoothEnabled="+"yes".equals(p.getString(2)); break;
                    }
                    if ("ThirdPersonCamera".equals(p.getString(1))) {
                        statement="this.activateCamera("+owner+","+"yes".equals(p.getString(2))+")"; break;
                    }
                    if ("Physics3D".equals(p.getString(1))) {
                        statement=owner+".physicsActive="+"yes".equals(p.getString(2)); break;
                    }
                    if ("Platformer3DKeyboardMapper".equals(p.getString(1)) || "Platformer3DMultitouchMapper".equals(p.getString(1))) {
                        statement=owner+(p.getString(1).contains("Keyboard") ? ".keyboardMapped=" : ".joystickMapped=")
                                +"yes".equals(p.getString(2));
                        break;
                    }
                    if ("Pathfinding".equals(p.getString(1)) || "NavMeshCharacter".equals(p.getString(1))) {
                        statement="this.navigator("+literal(p.getString(0))+").activate("+"yes".equals(p.getString(2))+")";
                        break;
                    }
                    if ("MultitouchButton".equals(p.getString(1)) || "ButtonFSM".equals(p.getString(1))) {
                        statement="this.activateControl("+literal(p.getString(0))+","+p.getString(2).equals("yes")+")";
                        break;
                    }
                    if (!"TopDownMovement".equals(p.getString(1))) { throw new IllegalArgumentException(op.toString()); }
                    statement=owner+".enabled="+p.getString(2).equals("yes");
                    break;
                case "ShowLayer": case "HideLayer":
                    statement="this.openLayer("+GDScene3DFrameCode.layer(p.getString(1))+","+name.equals("ShowLayer")+")";
                    break;
                case "Delete":
                    if (generator.lightSlot(p.getString(0))) {
                        statement="this.visible("+literal(p.getString(0))+",false)"; break;
                    }
                    // Expressions later in the same event can still read the deleted instance.
                    // Release stale anchors at the event boundary, before the next layout insertion.
                    if (generator.dynamicLayouts) {
                        restorePicks.append("        this.placements.releaseDeleted(").append(literal(p.getString(0))).append(");\n");
                    }
                    statement="this.deletePicked("+literal(p.getString(0))+")"
                            +(objectState && filter.equals(p.getString(0)) ? "; this.selection.put("+selected+",actor"+suffix+")" : "");
                    break;
                case "Create":
                    if (generator.lightSlot(p.getString(1))) {
                        statement="this.visible("+literal(p.getString(1))+",true); this.position("+literal(p.getString(1))
                                +","+expression(p.getString(2))+","+expression(p.getString(3))+")"; break;
                    }
                    if (generator.bar(p.getString(1)) || (generator.widgetLayout() && generator.overlayTemplate(p.getString(1)))) {
                        statement="this.widgets.create("+literal(p.getString(1))+","+expression(p.getString(2))+","+expression(p.getString(3))+","+expression(p.getString(4))+",0,0)";
                        break;
                    }
                    if (generator.overlayTemplate(p.getString(1))) {
                        statement="this.overlays.create("+literal(p.getString(1))+","+expression(p.getString(2))+","+expression(p.getString(3))+","+expression(p.getString(4))+")";
                        break;
                    }
                    statement="this.createObject("+literal(p.getString(1))+","+expression(p.getString(2))+","+expression(p.getString(3))+")";
                    if (!p.optString(4).isEmpty() && !generator.isText(p.getString(1))) {
                        code.append("        ").append(statement).append("; this.last().layer=").append(expression(p.getString(4))).append(";\n");
                        continue;
                    }
                    break;
                case "Scene3D::Base3DBehavior::SetCenterZ":
                    if (!"=".equals(p.getString(2))) { throw new IllegalArgumentException(name); }
                    statement="this.setCenterZ("+literal(p.getString(0))+","+expression(p.getString(3))+")";
                    break;
                case "MettreXY":
                case "SetXY":
                    if (!"=".equals(p.getString(1)) || !"=".equals(p.getString(3))) { throw new IllegalArgumentException(name); }
                    final String identifier=literal(p.getString(0));
                    final String horizontal=expression(p.getString(2));
                    final String vertical=expression(p.getString(4));
                    if (generator.isEmitter(p.getString(0))) {
                        final String emitter="this.emitters.get("+identifier+")";
                        statement=emitter+".centerX="+horizontal.replace("this.objectX("+identifier+")",emitter+".centerX")
                                +"; "+emitter+".centerY="+vertical.replace("this.objectY("+identifier+")",emitter+".centerY");
                        break;
                    }
                    if (horizontal.contains("this.objectX("+identifier+")") && vertical.contains("this.objectY("+identifier+")")) {
                        statement="for (final "+GDScene3DFrameCode.ACTOR_TYPE+" member : this.events.selected("+identifier+")) { member.move("
                                +horizontal.replace("this.objectX("+identifier+")","member.x")+","
                                +vertical.replace("this.objectY("+identifier+")","member.y")+"); }";
                    } else { statement="this.position("+identifier+","+horizontal+","+vertical+")"; }
                    break;
                case "SnapToGrid::SnapObjectToVirtualGrid":
                    statement="this.marker("+literal(p.getString(1))+").snap("+expression(p.getString(2))+","
                            +expression(p.getString(3))+","+expression(p.getString(4))+","+expression(p.getString(5))+")";
                    break;
                case "CreateByName":
                    statement="this.create("+literal(p.getString(1))+","+(generator.panelLayout()?textExpression(p.getString(2)):expression(p.getString(2)))+","
                            +expression(p.getString(3))+","+expression(p.getString(4))+")";
                    break;
                case "PlaySound":
                    statement="this.sound("+generator.asset(p.getString(1))+","+expression(p.getString(3))+","
                            +(p.optString(4).isEmpty() ? "1" : expression(p.getString(4)))+")";
                    break;
                case "PlayMusic": case "StopSoundChannel":
                case "PlaySoundOnChannel": case "SetSoundChannelVolume": case "SetSoundChannelPitch":
                    if (!Boolean.getBoolean("allbinary.test.mute") || !Boolean.getBoolean("allbinary.test.blockExternalLaunch")
                            || System.getProperty("gd.offline.unavailableServices","").isEmpty()) {
                        throw new IllegalArgumentException("Unsupported audio channel "+name);
                    }
                    System.out.println("Muted verification omitted "+name);
                    continue;
                case "AirControl3D::AirControl3D::SimulateMoveBackwardKey":
                case "AirControl3D::AirControl3D::SimulateMoveForwardKey":
                    statement=owner+".carControllers.get(0).tilt("+(name.endsWith("ForwardKey")?"-":"")+"90*seconds)"; break;
                case "ParticleEmitter3D::ParticleEmitter3D::SetFlow":
                case "ParticleEmitter3D::ParticleEmitter3D::SetStartSpeedMin":
                case "ParticleEmitter3D::ParticleEmitter3D::SetStartSpeedMax":
                    final String setting=name.endsWith("Flow") ? "flow" : name.endsWith("Min") ? "speedMin" : "speedMax";
                    statement=numericAssignment("this.emitters.get("+literal(p.getString(0))+")."+setting,p,1); break;
                case "ClearForces":
                    statement="this.clearForces("+literal(p.getString(0))+")"; break;
                case "FireBullet::FireBullet::Fire":
                case "FireBullet::FireBullet::FireTowardPosition":
                    final String sourceName=literal(p.getString(0));
                    final boolean aimed=name.endsWith("FireTowardPosition");
                    final String angle=aimed ? "this.directionTo("+owner+","+expression(p.getString(5))+","+expression(p.getString(6))+")"
                            : expression(p.getString(5));
                    final String fire="this.fire("+owner+","+literal(p.getString(4))+","+expression(p.getString(2))+","+expression(p.getString(3))
                            +","+angle+","+expression(p.getString(aimed ? 7 : 6))+")";
                    statement=active.equals(p.getString(0)) ? fire : "for (final "+GDScene3DFrameCode.ACTOR_TYPE+" shooter : this.matching("+sourceName
                            +")) { this.selection.put("+sourceName+",shooter); "+fire+"; } this.selection.remove("+sourceName+")";
                    break;
                case "AddForceAL":
                    if (!p.optString(3).isEmpty() && !"0".equals(p.getString(3)) && !"1".equals(p.getString(3))) {
                        throw new IllegalArgumentException("Unknown polar force duration");
                    }
                    final String method="1".equals(p.optString(3)) ? "retainForce" : "force";
                    final String force=method+"("+expression(p.getString(1))+","+expression(p.getString(2))
                            +("force".equals(method)?",seconds)":")");
                    statement=active.equals(p.getString(0)) ? owner+"."+force
                            : "for (final "+GDScene3DFrameCode.ACTOR_TYPE+" moving : this.matching("+literal(p.getString(0))+")) { moving."+force+"; }";
                    break;
                case "Scene3D::Base3DBehavior::TurnAroundX":
                    statement="for (final "+GDScene3DFrameCode.ACTOR_TYPE+" rotating : this.events.selected("+literal(p.getString(0))+")) { rotating.rotationX += ("
                            +expression(p.getString(2))+") * seconds; }"; break;
                case "Rotate":
                    statement="for (final "+GDScene3DFrameCode.ACTOR_TYPE+" rotating : this.events.selected("+literal(p.getString(0))+")) { rotating.angle += ("
                            +expression(p.getString(1))+") * seconds; }"; break;
                case "SetNumberObjectVariable":
                    if (generator.isTeam(p.getString(0)) && p.getString(3).equals(p.getString(0)+".X()") && "=".equals(p.getString(2))) {
                        statement="for (final "+GDScene3DFrameCode.ACTOR_TYPE+" member : this.matching("+literal(p.getString(0))+")) { member.variables.put("+literal(p.getString(1))+",member.x); }";
                        break;
                    }
                    final String field=memberKey(p.getString(1));
                    final String opCode=p.getString(2);
                    if (!"=".equals(opCode) && !"+".equals(opCode) && !"-".equals(opCode)) { throw new IllegalArgumentException(name); }
                    final String old="=".equals(opCode) ? "" : owner+".variables.getOrDefault("+field+",0.0)"+opCode;
                    statement=owner+".variables.put("+field+",(double)("+old+"("+expression(p.getString(3))+")))";
                    break;
                case "Scene3D::Base3DBehavior::SetZ":
                    if ("+".equals(p.getString(2)) || "-".equals(p.getString(2))) {
                        statement=owner+".z"+p.getString(2)+"="+expression(p.getString(3)); break;
                    }
                    if (!"=".equals(p.getString(2))) { throw new IllegalArgumentException(name); }
                    statement="this.setZ("+literal(p.getString(0))+","+expression(p.getString(3))+")";
                    break;
                case "ThirdPersonCamera::ThirdPersonCamera::SetElevationAngleOffset":
                case "ThirdPersonCamera::ThirdPersonCamera::SetRotationHalfwayDuration":
                    if (!"=".equals(p.getString(2)) && !"+".equals(p.getString(2))) { throw new IllegalArgumentException(name); }
                    statement="this."+(name.endsWith("SetElevationAngleOffset")?"elevationOffset":"rotationHalf")
                            +("+".equals(p.getString(2)) ? "+=" : "=")+expression(p.getString(3)); break;
                case "ThirdPersonCamera::ThirdPersonCamera::SetCameraRotation":
                    if ("=".equals(p.getString(2))) { statement="this.yaw=Math.toRadians("+expression(p.getString(3))+")"; }
                    else if ("+".equals(p.getString(2))) { statement="this.turnCamera("+expression(p.getString(3))+")"; }
                    else { throw new IllegalArgumentException(name); }
                    break;
                case "ThirdPersonCamera::ThirdPersonCamera::JumpToTargetedRotation":
                    statement="this.snapRotation("+owner+")"; break;
                case "ThirdPersonCamera::ThirdPersonCamera::SetTargetedRotationAngle":
                    if ("=".equals(p.getString(2))) { statement="this.targetAngle("+expression(p.getString(3))+")"; }
                    else if ("+".equals(p.getString(2)) || "-".equals(p.getString(2))) {
                        statement="this.targetAngle(this.targetAngle"+p.getString(2)+"("+expression(p.getString(3))+"))";
                    } else { throw new IllegalArgumentException(name); }
                    break;
                case "ThirdPersonCamera::ThirdPersonCamera::SetDistance":
                    if (!"=".equals(p.getString(2))) { throw new IllegalArgumentException(name); }
                    statement="if (this.count("+literal(p.getString(0))+")>0) { "+owner+".distance="+expression(p.getString(3))+"; }";
                    break;
                case "Scene3D::Base3DBehavior::SetRotationX":
                case "Scene3D::Base3DBehavior::SetRotationY":
                    final String property=name.endsWith("X")?"rotationX":"rotationY";
                    if (generator.isEmitter(p.getString(0))) {
                        if (!"=".equals(p.getString(2))) { throw new IllegalArgumentException("Emitter rotation operator "+p); }
                        statement="this.orientEmitter("+literal(p.getString(0))+","+name.endsWith("X")+","+expression(p.getString(3))+")";
                    } else {
                        statement=numericAssignment(owner+"."+property,p,2);
                    }
                    break;
                default: throw new IllegalArgumentException("Unsupported frame action "+name);
            }
            }
            code.append(tests.isEmpty()?"        ":"            ").append(statement).append(";\n");
        }
        if (event.has("events")) {
            emitChildren(code,event.getJSONArray("events"),generator,active);
        }
        code.append(restore);
        for (int i=0;i<pending;i++) { code.append("            });\n"); }
        if (!tests.isEmpty()) { code.append("        }\n"); }
        if (pair) { code.append("        }\n        this.selection.remove(").append(second).append(");\n"); }
        code.append(restorePicks);
        if (objectState) {
            code.append("        }\n        if (outer").append(suffix).append("!=null) { this.selection.put(")
                    .append(selected).append(",outer").append(suffix).append("); } else { this.selection.remove(").append(selected).append("); }\n");
        }
        if (repeated || repeatCount) { code.append("        }\n"); }
    }

    private static void emitChildren(final StringBuilder code,final JSONArray children,final GDScene3DJavaGenerator generator,final String active) {
            String previous="";
            for (int i=0;i<children.length();i++) {
                final JSONObject child=children.getJSONObject(i);
                if (child.optBoolean("disabled",false) || child.getString("type").endsWith("::Comment")) { continue; }
                final boolean alternate=child.getString("type").endsWith("::Else");
                if (alternate && previous.isEmpty()) { throw new IllegalArgumentException("Else without a preceding event"); }
                int next=i+1;
                while (next<children.length() && (children.getJSONObject(next).optBoolean("disabled",false)
                        || children.getJSONObject(next).getString("type").endsWith("::Comment"))) { next++; }
                final String mark=next<children.length() && children.getJSONObject(next).getString("type").endsWith("::Else")
                        ? (alternate ? previous : "matched"+code.length()) : "";
                if (!alternate && !mark.isEmpty()) { code.append("        boolean ").append(mark).append("=false;\n"); }
                if (alternate) { code.append("        if (!").append(previous).append(") {\n"); }
                GDScene3DFrameCode.emit(code,child,generator,active,mark);
                if (alternate) { code.append("        }\n"); }
                previous=mark;
            }
    }

    private static String translate(final JSONArray args,final boolean horizontal,final String active) {
        final String object=args.getString(0);
        final String op=args.getString(1);
        if (!"+".equals(op) && !"-".equals(op)) { throw new IllegalArgumentException(args.toString()); }
        final String suffix=(horizontal?".x":".y")+op+"=("+expression(args.getString(2))+")";
        if (object.equals(active)) { return reference(object)+suffix; }
        return "for (final "+GDScene3DFrameCode.ACTOR_TYPE+" element : this.pieces) { if (element.matches("+literal(object)+")) { element"+suffix+"; } }";
    }

    private static String sceneValue(final String value) {
        return value.indexOf('.')>0 && !value.contains("(") && Character.isJavaIdentifierStart(value.charAt(0))
                ? "this.variable("+literal(value)+")" : expression(value);
    }

    static String orbit(final JSONArray p) {
        if (p.length()>=9) {
            return "this.orbit("+expression(p.getString(1))+","+expression(p.getString(2))+","+expression(p.getString(3))
                    +","+expression(p.getString(4))+","+expression(p.getString(5))+","+expression(p.getString(6))+")";
        }
        return "this.orbit("+expression(p.getString(1))+","+expression(p.getString(2))+","+expression(p.getString(3))
                +","+expression(p.getString(4))+","+expression(p.getString(5))+")";
    }
}
