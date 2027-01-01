/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.util.BasicArrayList;

/** Event-based extension wrapper with a fresh parameter and object scope on every invocation. */
@groovy.transform.CompileStatic
public class GDExtensionExpression extends GDNode {
    private final GDGlobals game;

    private final Object registry;

    private final String[] names;

    private Object result = 0;

    public GDExtensionExpression(final int id, final GDGlobals game, final Object registry, final String[] names) {
        super(id);
        this.@game = game;
        this.@names = names;
        this.@registry = registry;
    }

    @Override
    public final boolean processExtensionParams(final Object[] objects, final int[] ints, final long[] longs, final float[] floats) {
        final Frame frame = new Frame(GDSceneGlobals.current(), this.game, this.registry);
        if (objects != null && objects.length > 0 && objects[0] instanceof HashMap) {
            for (final Map.Entry<?, ?> entry : (((HashMap<?, ?>) objects[0])).entrySet()) {
                if (entry.getValue() instanceof GDGameLayer) {
                    frame.bind(String.valueOf(entry.getKey()), entry.getValue());
                }
            }
        }
        for (int i = 1; i < this.names.length; i++) {
            if (objects != null && i < objects.length && objects[i] != null) {
                frame.bind(this.names[i], objects[i]);
            } else if (ints != null && i < ints.length) {
                frame.bind(this.names[i], ints[i]);
            }
        }
        try {
            if (objects != null && objects.length > 0 && objects[0] instanceof String[][]) {
                for (final String[] entry : ((String[][]) objects[0])) {
                    frame.defaultValue(entry[0], entry[1], entry[2]);
                }
            }
            this.evaluate(frame);
            this.@result = frame.@hasReturn ? frame.@returned : Double.valueOf(frame.@result);
            return true;
        } catch (final Exception problem) {
            throw new IllegalStateException(problem);
        }
    }

    /** Bind one selected instance, keeping the original scene expression context. */
    @groovy.transform.PackageScope void applyTo(final GDInstruction caller, final GDGameLayer layer, final String[][] defaults) throws Exception {
        final Object[] args = new Object[this.names.length];
        args[0] = defaults;
        args[1] = layer;
        args[2] = caller.p(1);
        for (int i = 3; i < args.length; i++) {
            final String argument = caller.p(i - 1);
            if (this.numericParameter(i)) {
                args[i] = Double.valueOf(caller.n(i - 1));
            } else {
                args[i] = argument;
            }
        }
        this.processExtensionParams(args, new int[args.length], new long[args.length], new float[args.length]);
    }

    /** Dispatch scene action parameters to all selected instances of a behavior. */
    public boolean processBehavior(final GDSceneGlobals scene, final String[] params, final String[] types, final int index, final GDGameLayer[] picks, final GDExtensionObjectList... factories) throws Exception {
        final Frame frame = new Frame(scene, this.game, this.registry);
        final ArrayList<GDGameLayer> layers = new ArrayList<>();
        frame.@context = picks;
        frame.collect(params[0], layers);
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = layers.get(i);
            if (index >= 0 && i != index) {
                continue;
            }
            if (picks.length > 0 && !GDExtensionExpression.contains(picks, layer) && GDExtensionExpression.hasSelection(picks, layers)) {
                continue;
            }
            final Object[] args = new Object[this.names.length];
            args[1] = layer;
            for (int p = 1; p < types.length && p < params.length; p++) {
                if (('objectListOrEmptyIfJustDeclared'.equals(types[p]) || 'objectList'.equals(types[p])) && factories.length > 0) {
                    args[p + 1] = factories[0];
                } else if ('expression'.equals(types[p])) {
                    args[p + 1] = Double.valueOf(frame.number(params[p]));
                } else {
                    args[p + 1] = frame.text(params[p]);
                }
            }
            if (args.length == types.length + 2 && 'Value'.equals(this.names[this.names.length - 1]) && params.length > types.length) {
                // Some ActionWithOperator declarations include the value parameter in their signature.
                final int valueIndex = '='.equals(params[types.length - 1]) ? types.length : types.length + 1;
                if (valueIndex < params.length) {
                    args[args.length - 1] = frame.number(params[valueIndex]);
                }
            }
            this.processExtensionParams(args, new int[args.length], new long[args.length], new float[args.length]);
        }
        return true;
    }

    private static boolean contains(final GDGameLayer[] picks, final GDGameLayer layer) {
        for (final GDGameLayer picked : picks) {
            if (picked === layer) {
                return true;
            }
        }
        return false;
    }

    private static boolean hasSelection(final GDGameLayer[] picks, final ArrayList<GDGameLayer> layers) {
        for (final GDGameLayer picked : picks) {
            if (layers.contains(picked)) {
                return true;
            }
        }
        return false;
    }

    public void initializeBehavior(final BasicArrayList layers, final String behavior, final String[][] defaults) throws Exception {
        final GDInstructionVariables variables = GDSceneGlobals.current().@instructions.@variables;
        final String initialized = '__behavior.' + behavior + '.__initialized';
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (variables.has(layer.@gdObject, initialized)) {
                continue;
            }
            final Object[] parameters = new Object[] {defaults, layer, behavior};
            this.processExtensionParams(parameters, new int[3], new long[3], new float[3]);
            variables.set(layer.@gdObject, initialized, true);
        }
    }

    public void stepBehavior(final BasicArrayList layers, final String behavior, final String[][] defaults) {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (!GDSceneGlobals.current().@instructions.enabled(layer, behavior)) {
                continue;
            }
            final Object[] parameters = new Object[] {defaults, layer, behavior};
            this.processExtensionParams(parameters, new int[3], new long[3], new float[3]);
        }
    }

    protected String operatorGetter() {
        return '';
    }

    protected boolean numericParameter(final int position) {
        return false;
    }

    protected void evaluate(final Frame frame) throws Exception {
        throw new UnsupportedOperationException('Missing expression body');
    }

    @Override
    public final Object getReturnValue() {
        return this.result;
    }

    public static final class Frame extends GDInstructionOperands {
        private final HashMap<String, ArrayList<GDGameLayer>> groups = new HashMap<>();

        private final HashMap<String, GDExtensionObjectList> factories = new HashMap<>();

        private int iterationCount;

        public boolean canContinue() {
            if (++this.iterationCount > 1000000) {
                throw new IllegalStateException('Extension loop did not finish');
            }
            return true;
        }

        public int repetitions(final String expression) throws Exception {
            return Math.max(0, ((int) this.number(expression)));
        }

        private String indexedPath(final String path) throws Exception {
            int start = path.indexOf(((int) ('[' as char)));
            if (start < 0) {
                return path;
            }
            final StringBuilder result = new StringBuilder(path.substring(0, start));
            while (start >= 0) {
                final int end = path.indexOf(((int) (']' as char)), start + 1);
                if (end < 0) {
                    throw new IllegalArgumentException(path);
                }
                final String key = path.substring(start + 1, end);
                if (key.contains('GetArgumentAsString(')) {
                    result.append(('.' as char)).append(this.text(key));
                } else if (this.@arguments.get(key) instanceof String) {
                    result.append(('.' as char)).append(this.@arguments.get(key));
                } else {
                    result.append(('.' as char)).append(((int) this.number(key)));
                }
                start = path.indexOf(((int) ('[' as char)), end + 1);
                result.append(path, end + 1, start < 0 ? path.length() : start);
            }
            return result.toString();
        }

        private double result;

        private Object returned = 0;

        private boolean hasReturn;

        private boolean receiverDeleted;

        private final Object registry;

        Frame(final GDSceneGlobals scene, final GDGlobals game, final Object registry) {
            super(scene, game);
            this.@registry = registry;
        }

        @groovy.transform.PackageScope void bind(final String name, final Object value) {
            final ArrayList<GDGameLayer> layers = new ArrayList<>();
            if (value instanceof GDExtensionObjectList) {
                final GDExtensionObjectList factory = ((GDExtensionObjectList) value);
                this.factories.put(name, factory);
                this.bind(name, factory.@instances);
                return;
            }
            if (value instanceof BasicArrayList) {
                final BasicArrayList group = ((BasicArrayList) value);
                for (int i = 0; i < group.size(); i++) {
                    layers.add(((GDGameLayer) group.get(i)));
                }
            } else if (value instanceof GDGameLayer[]) {
                for (final GDGameLayer layer : ((GDGameLayer[]) value)) {
                    if (layer != null) {
                        layers.add(layer);
                    }
                }
            } else if (value instanceof GDGameLayer) {
                layers.add(((GDGameLayer) value));
            } else {
                this.@arguments.put(name, value);
                return;
            }
            this.groups.put(name, layers);
            if (!layers.isEmpty()) {
                this.select(name, layers.get(0));
            }
        }

        public ArrayList<GDGameLayer> layers(final String name) {
            if (!this.groups.containsKey(name)) {
                throw new IllegalArgumentException('No object argument ' + name);
            }
            return this.groups.get(name);
        }

        public ArrayList<GDGameLayer> snapshot(final String name) {
            // Creation and deletion inside a ForEach must not mutate its iterator.
            return new ArrayList<>(this.layers(name));
        }

        public void select(final String name, final GDGameLayer layer) {
            this.@arguments.put(name, layer);
        }

        @Override
        @groovy.transform.PackageScope void collect(final String name, final ArrayList<GDGameLayer> list) throws Exception {
            if (this.groups.containsKey(name)) {
                list.clear();
                if (this.@arguments.get(name) instanceof GDGameLayer) {
                    list.add(((GDGameLayer) this.@arguments.get(name)));
                }
            } else {
                super.collect(name, list);
            }
        }

        @Override
        @groovy.transform.PackageScope int countInstances(final String name, final boolean picked) throws Exception {
            if (this.groups.containsKey(name)) {
                return this.groups.get(name).size();
            }
            return super.countInstances(name, picked);
        }

        public ArrayList<String> childKeys(final String source) throws Exception {
            final ArrayList<String> keys = new ArrayList<>();
            final Object container = this.@variables.get(this.@scene, source);
            if (container instanceof Map) {
                for (final Object key : (((Map<?, ?>) container)).keySet()) {
                    keys.add(String.valueOf(key));
                }
            } else if (container.getClass().isArray()) {
                for (int i = 0; i < Array.getLength(container); i++) {
                    keys.add(Integer.toString(i));
                }
            }
            return keys;
        }

        public void bindChild(final String source, final String key, final String keyName, final String valueName) throws Exception {
            final Object container = this.@variables.get(this.@scene, source);
            final Object child = container instanceof Map ? (((Map<?, ?>) container)).get(key) : Array.get(container, Integer.parseInt(key));
            if (!keyName.isEmpty()) {
                this.@arguments.put(keyName, key);
            }
            if (!valueName.isEmpty()) {
                this.@arguments.put(valueName, child);
            }
        }

        public void animateClones() throws Exception {
            final GDGameLayer source = this.target('Object');
            if (source.isDestroyed()) {
                return;
            }
            GDShadowClones shadows = this.@state.@shadows.get(source);
            if (shadows == null) {
                shadows = new GDShadowClones(source);
                this.@state.@shadows.put(source, shadows);
            }
            shadows.animate(this.@state, this.factories.get('Clone'), ((int) this.number('ClonesCount')), ((int) this.number('FramesGap')), this.number('OpacityStart'), this.number('OpacityEnd'), this.number('ScaleEnd'), Boolean.TRUE.equals(this.behaviorField('MatchScaleX')), Boolean.TRUE.equals(this.behaviorField('MatchScaleY')), Boolean.TRUE.equals(this.behaviorField('MatchAngle')), Boolean.TRUE.equals(this.behaviorField('MatchAnimation')), Boolean.TRUE.equals(this.behaviorField('MatchAnimationFrame')), Boolean.TRUE.equals(this.behaviorField('MatchHorizontalFlip')), Boolean.TRUE.equals(this.behaviorField('MatchVerticalFlip')));
        }

        public void snapPointyGrid() throws Exception {
            final double width = this.number('CellWidth');
            final double height = this.number('CellHeight');
            if (width <= 0 || height <= 0) {
                return;
            }
            final double offsetX = this.number('OffsetX');
            final double offsetY = this.number('OffsetY');
            for (final GDGameLayer layer : this.layers('Object')) {
                // Round in cube coordinates and correct the largest error to retain x + y + z = 0.
                final double z = (layer.@gdObject.Y() - offsetY) * 4 / (3 * height);
                final double x = (layer.@gdObject.X() - offsetX) / width - 0.5d * z;
                final double y = -x - z;
                double column = Math.floor(x + 0.5d);
                double row = Math.floor(z + 0.5d);
                final double diagonal = Math.floor(y + 0.5d);
                final double dx = Math.abs(column - x);
                final double dy = Math.abs(diagonal - y);
                final double dz = Math.abs(row - z);
                if (dx > dy && dx > dz) {
                    column = -diagonal - row;
                } else if (dy <= dz) {
                    row = -column - diagonal;
                }
                final int px = ((int) Math.round((column + row * 0.5d) * width + offsetX));
                final int py = ((int) Math.round(row * 0.75d * height + offsetY));
                layer.setPosition(px, py, layer.getZP());
                layer.updateGDObject(0);
            }
        }

        public void setNoiseFrequency() {
            final String name = this.extension + '/' + this.@arguments.get('Name');
            this.@state.@noiseFrequencies.put(name, Double.parseDouble(String.valueOf(this.@arguments.get('Frequency'))));
        }

        public void readNoiseFrequency() {
            final String name = this.extension + '/' + this.@arguments.get('Name');
            this.@result = this.@state.@noiseFrequencies.getOrDefault(name, 0.0d);
        }

        public void assign(final String path, final String op, final String source) throws Exception {
            this.assign(this.@scene, this.indexedPath(path), op, source);
        }

        private void assign(final Object owner, final String path, final String op, final String source) throws Exception {
            final double right = this.number(source);
            if ('='.equals(op)) {
                this.@variables.set(owner, path, right);
                return;
            }
            final double left = this.@variables.has(owner, path) ? (((Number) this.@variables.get(owner, path))).doubleValue() : 0;
            switch (op) {
                case '+':
                    this.@variables.set(owner, path, left + right);
                    break;
                case '-':
                    this.@variables.set(owner, path, left - right);
                    break;
                case '*':
                    this.@variables.set(owner, path, left * right);
                    break;
                case '/':
                    this.@variables.set(owner, path, left / right);
                    break;
                default:
                    throw new IllegalArgumentException('Assignment ' + op);
            }
        }

        public boolean firstStep(final String event) throws Exception {
            final GDGameLayer layer = this.target('Object');
            final String key = this.propertyPath(String.valueOf(this.@arguments.get('Behavior')), 'firstStep' + event);
            if (this.@variables.has(layer.@gdObject, key)) {
                return false;
            }
            this.@variables.set(layer.@gdObject, key, Boolean.TRUE);
            return true;
        }

        private double timerSeconds(final String[] params) throws Exception {
            return this.@state.objectSeconds(this.target(params[0]), this.text(params[1]));
        }

        private Object dispatch(final String type, final String[] parameters) throws Exception {
            final GDNode function = this.@game.extensionNode(type.replace('::', '__') + 'GDNode', this.registry);
            // Free functions may receive the caller's object as a hidden scene argument.
            final boolean callerSlot = function instanceof GDExtensionExpression && type.indexOf('::') == type.lastIndexOf('::') && parameters.length > (((GDExtensionExpression) function)).@names.length && this.@arguments.get(parameters[0]) instanceof GDGameLayer;
            final int start = parameters.length > 0 && (parameters[0].isEmpty() || callerSlot) ? 1 : 0;
            final Object[] args = new Object[parameters.length + 1];
            for (int i = start; i < parameters.length; i++) {
                final String token = parameters[i];
                final int dot = token.indexOf(((int) ('.' as char)));
                if (this.factories.containsKey(token)) {
                    args[i - start + 1] = this.factories.get(token);
                } else if (dot > 0 && this.@arguments.get(token.substring(0, dot)) instanceof Map) {
                    args[i - start + 1] = this.@variables.get(this.@arguments.get(token.substring(0, dot)), token.substring(dot + 1));
                } else if (this.@arguments.containsKey(token)) {
                    args[i - start + 1] = this.@arguments.get(token);
                } else if (function instanceof GDExtensionExpression && (((GDExtensionExpression) function)).numericParameter(i - start + 1) && !token.isEmpty()) {
                    args[i - start + 1] = this.number(token);
                } else if (token.contains('::')) {
                    args[i - start + 1] = this.property(token.replace('::this.gdUtil.', '::'));
                } else {
                    args[i - start + 1] = this.text(token);
                }
            }
            if (function instanceof GDExtensionExpression) {
                final GDExtensionExpression action = ((GDExtensionExpression) function);
                final String getterName = action.operatorGetter();
                if (!getterName.isEmpty() && args.length > 2 && parameters.length >= start + 2) {
                    final String operator = parameters[start];
                    final double operand = this.number(parameters[start + 1]);
                    final int target = action.@names.length - 1;
                    System.arraycopy(args, 3, args, 1, target - 1);
                    double value = operand;
                    if (!'='.equals(operator)) {
                        final GDNode getter = this.@game.extensionNode(getterName, this.registry);
                        getter.processExtensionParams(args, new int[args.length], new long[args.length], new float[args.length]);
                        final double previous = (((Number) getter.getReturnValue())).doubleValue();
                        switch (operator) {
                            case '+':
                                value = previous + operand;
                                break;
                            case '-':
                                value = previous - operand;
                                break;
                            case '*':
                                value = previous * operand;
                                break;
                            case '/':
                                value = previous / operand;
                                break;
                            default:
                                throw new IllegalArgumentException('Unsupported operator ' + operator);
                        }
                    }
                    args[target] = value;
                }
            }
            function.processExtensionParams(args, new int[args.length], new long[args.length], new float[args.length]);
            return function.getReturnValue();
        }

        public boolean condition(final String type, final boolean inverted, final String[] parameters) throws Exception {
            if (this.receiverDeleted) {
                return false;
            }
            if (type.startsWith('PlayingCard::PlayingCard::Check')) {
                return inverted != this.checkCard(this.target(parameters[0]), type, String.valueOf(this.@arguments.getOrDefault(parameters[1], parameters[1])), parameters[2]);
            }
            if ('GlobalVolume'.equals(type)) {
                return inverted != GDInstructionOperands.compare(this.@game.masterVolume(), parameters[1], this.number(parameters[2]));
            }
            if ('SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked'.equals(type) || 'SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked'.equals(type)) {
                return inverted != this.@state.justSwitched(this.target(parameters[0]), type.endsWith('BeenChecked'));
            }
            if ('SpriteToggleSwitch::SpriteToggleSwitch::IsHovered'.equals(type)) {
                final GDGameLayer button = this.target(parameters[0]);
                return inverted != (button.isVisible() && this.@state.hovered(button, this.@util.MouseX(), this.@util.MouseY()));
            }
            if ('ObjectTimer'.equals(type)) {
                return inverted != (this.timerSeconds(parameters) > this.number(parameters[2]));
            }
            if ('CompareObjectTimer'.equals(type)) {
                return inverted != GDInstructionOperands.compare(this.timerSeconds(parameters), parameters[2], this.number(parameters[3]));
            }
            switch (type) {
                case 'VarGlobal':
                    return inverted != GDInstructionOperands.compare(this.numericVariable(this.@game, this.indexedPath(parameters[0])), parameters[1], this.number(parameters[2]));
                case 'NumberVariable':
                case 'BuiltinCommonInstructions::CompareNumbers':
                    return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
                case 'BehaviorActivated':
                    return inverted != this.@state.enabled(this.target(parameters[0]), String.valueOf(this.@arguments.getOrDefault(parameters[1], parameters[1])));
                case 'Speed':
                case 'Vitesse':
                    return inverted != GDInstructionOperands.compare(this.@state.@eventForces.speed(this.target(parameters[0])), parameters[1], this.number(parameters[2]));
                case 'MouseButtonPressed':
                    return inverted != this.@state.pointerDown();
                case 'IsCursorOnObject':
                    return inverted != this.@state.hovered(this.target(parameters[0]), this.@util.MouseX(), this.@util.MouseY());
                case 'CompareObjectText':
                case 'TextObject::String':
                    return inverted != GDInstructionOperands.compare(this.target(parameters[0]).Text().compareTo(this.text(parameters[2])), parameters[1], 0);
                case 'VarObjet':
                    final GDGameLayer layer = this.target(parameters[0]);
                    final String path = this.indexedPath(parameters[1]);
                    final Object current = this.@variables.has(layer.@gdObject, path) ? this.@variables.get(layer.@gdObject, path) : 0;
                    final String numericText = String.valueOf(current).trim();
                    final double number = numericText.isEmpty() ? 0 : Double.parseDouble(numericText);
                    return inverted != GDInstructionOperands.compare(number, parameters[2], this.number(parameters[3]));
                case 'VariableChildExists2':
                    if (this.@arguments.containsKey(parameters[0])) {
                        return inverted != this.@variables.has(this.@arguments.get(parameters[0]), this.text(parameters[1]));
                    }
                    break;
                case 'BooleanVariable':
                    if (parameters[0].contains('[')) {
                        return inverted != (Boolean.TRUE.equals(this.@variables.get(this.@scene, this.indexedPath(parameters[0]))) == this.truth(parameters[1]));
                    }
                    if (this.@arguments.containsKey(parameters[0])) {
                        return inverted != (this.truth(String.valueOf(this.@arguments.get(parameters[0]))) == this.truth(parameters[1]));
                    }
                    if (this.hasBehaviorField(parameters[0])) {
                        return inverted != (Boolean.TRUE.equals(this.behaviorField(parameters[0])) == this.truth(parameters[1]));
                    }
                    break;
                case 'StringVariable':
                    if (this.@arguments.containsKey(parameters[0]) || this.hasBehaviorField(parameters[0])) {
                        final Object source = this.@arguments.containsKey(parameters[0]) ? this.@arguments.get(parameters[0]) : this.behaviorField(parameters[0]);
                        return inverted != GDInstructionOperands.compare(String.valueOf(source).compareTo(this.text(parameters[2])), parameters[1], 0);
                    }
                    break;
                case 'CompareArgumentAsString':
                    final String argument = String.valueOf(this.@arguments.getOrDefault(this.text(parameters[0]), ''));
                    return inverted != GDInstructionOperands.compare(argument.compareTo(this.text(parameters[2])), parameters[1], 0);
                case 'TiledSpriteObject::Opacity':
                    return inverted != GDInstructionOperands.compare(this.target(parameters[0]).@gdObject.@opacity, parameters[1], this.number(parameters[2]));
                case 'SceneVariableAsBoolean':
                    return inverted != (Boolean.TRUE.equals(this.@variables.get(this.@scene, parameters[0])) == this.truth(parameters[1]));
                case 'DepartScene':
                    return inverted != this.@state.@sceneStarted;
                case 'KeyFromTextPressed':
                    return inverted != this.@state.held(this.text(parameters[1]));
                case 'KeyFromTextReleased':
                    return inverted != this.@state.justReleased(this.text(parameters[1]));
                case 'CollisionNP':
                    return inverted != this.collides(parameters[0], parameters[1]);
                case 'FlippableCapability::FlippableBehavior::FlippedY':
                case 'FlippedY':
                    return inverted != (this.target(parameters[0]).@gdObject.@scaleY < 0);
                case 'FlippableCapability::FlippableBehavior::FlippedX':
                case 'FlippedX':
                    return inverted != (this.target(parameters[0]).@gdObject.@scaleX < 0);
                case 'Distance':
                    final double dx = this.number(parameters[0] + '.CenterX()') - this.number(parameters[1] + '.CenterX()');
                    final double dy = this.number(parameters[0] + '.CenterY()') - this.number(parameters[1] + '.CenterY()');
                    return inverted != (Math.hypot(dx, dy) <= this.number(parameters[2]));
                case 'ObjectVariableAsBoolean':
                    final Object flag = this.@variables.get(this.target(parameters[0]).@gdObject, parameters[1]);
                    return inverted != (Boolean.TRUE.equals(flag) == this.truth(parameters[2]));
                case 'PosX':
                case 'PosY':
                    final double position = this.number(parameters[0] + '.' + type.substring(3) + '()');
                    return inverted != GDInstructionOperands.compare(position, parameters[1], this.number(parameters[2]));
                case 'BoundingBoxCenterX':
                case 'BoundingBoxLeft':
                case 'BoundingBoxRight':
                case 'BoundingBoxCenterY':
                case 'BoundingBoxTop':
                case 'BoundingBoxBottom':
                    return inverted != GDInstructionOperands.compare(GDInstructionOperands.property(this.target(parameters[0]).@gdObject, type), parameters[1], this.number(parameters[2]));
                case 'PickedInstancesCount':
                    return inverted != GDInstructionOperands.compare(this.layers(parameters[0]).size(), parameters[1], this.number(parameters[2]));
                case 'PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle':
                    return inverted != this.@scene.@instructions.@platforms.moving(this.target(parameters[0]));
                case 'PlatformBehavior::CanJump':
                    return inverted != this.@state.@platforms.canJump(this.target(parameters[0]));
                case 'PlatformBehavior::IsJumping':
                    return inverted != this.@state.@platforms.jumping(this.target(parameters[0]));
                case 'GetArgumentAsBoolean':
                    return inverted != this.truth(String.valueOf(this.@arguments.get(GDInstructionOperands.unquote(parameters[0]))));
                default:
                    break;
            }
            if (type.equals('LayerVisible')) {
                final GDGameLayer layer = this.target('Object');
                return inverted != (layer.isVisible() && layer.@gdObject.@gdLayerName.equals(this.text(parameters[1])));
            }
            if (type.equals('Visible')) {
                return inverted != this.target(parameters[0]).isVisible();
            }
            if (type.equals('SourisX') || type.equals('SourisY')) {
                final String layer = this.text(parameters[3]);
                final double coordinate = type.equals('SourisX') ? this.@util.MouseX() + this.@state.cameraLeft(layer) : this.@util.MouseY() + this.@state.cameraTop(layer);
                return inverted != GDInstructionOperands.compare(coordinate, parameters[1], this.number(parameters[2]));
            }
            if (type.equals('SourisBouton')) {
                return inverted != this.@state.@touchStarted;
            }
            if (type.equals('Egal')) {
                return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
            }
            final int property = type.lastIndexOf('::Property');
            if (property > 0) {
                final String name = this.propertyPath(String.valueOf(this.@arguments.get(parameters[1])), type.substring(property + 10));
                final Object value = this.@variables.get(this.target(parameters[0]).@gdObject, name);
                if (parameters.length == 2) {
                    return inverted != Boolean.TRUE.equals(value);
                }
                if (value instanceof String) {
                    return inverted != GDInstructionOperands.compare((((String) value)).compareTo(this.text(parameters[3])), parameters[2], 0);
                }
                return inverted != GDInstructionOperands.compare((((Number) value)).doubleValue(), parameters[2], this.number(parameters[3]));
            }
            if (type.startsWith(this.extension + '::')) {
                return inverted != Boolean.TRUE.equals(this.dispatch(type, parameters));
            }
            if ('VarScene'.equals(type)) {
                if (parameters[0].endsWith(']')) {
                    return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
                }
                final String path = this.indexedPath(parameters[0]);
                final Object left = this.@variables.has(this.@scene, path) ? this.@variables.get(this.@scene, path) : 0;
                return inverted != GDInstructionOperands.compare((((Number) left)).doubleValue(), parameters[1], this.number(parameters[2]));
            }
            if ('Angle'.equals(type)) {
                final GDGameLayer layer = ((GDGameLayer) this.@arguments.get(parameters[0]));
                return inverted != GDInstructionOperands.compare(layer.@gdObject.Angle(), parameters[1], this.number(parameters[2]));
            }
            final GDInstruction instruction = new GDInstruction(this.@scene, this.@game, new BasicArrayList[0], type, inverted, parameters);
            instruction.@arguments.putAll(this.@arguments);
            return instruction.execute();
        }

        private boolean truth(final String value) {
            return 'true'.equalsIgnoreCase(value) || 'yes'.equalsIgnoreCase(value) || '1'.equals(value);
        }

        private boolean overlap(final GDGameLayer a, final GDGameLayer b) {
            return a !== b && a.@gdObject.X() < b.@gdObject.X2() && a.@gdObject.X2() > b.@gdObject.X() && a.@gdObject.Y() < b.@gdObject.Y2() && a.@gdObject.Y2() > b.@gdObject.Y();
        }

        private boolean collides(final String first, final String second) {
            if (!this.@arguments.containsKey(first)) {
                return false;
            }
            final GDGameLayer a = this.target(first);
            for (final GDGameLayer b : this.layers(second)) {
                if (this.overlap(a, b)) {
                    return true;
                }
            }
            return false;
        }

        private void separate(final GDGameLayer a, final GDGameLayer b) {
            if (!this.overlap(a, b)) {
                return;
            }
            final int left = b.@gdObject.X() - a.@gdObject.X2();
            final int right = b.@gdObject.X2() - a.@gdObject.X();
            final int top = b.@gdObject.Y() - a.@gdObject.Y2();
            final int bottom = b.@gdObject.Y2() - a.@gdObject.Y();
            final int dx = Math.abs(left) < Math.abs(right) ? left : right;
            final int dy = Math.abs(top) < Math.abs(bottom) ? top : bottom;
            final boolean horizontal = Math.abs(dx) < Math.abs(dy);
            a.setPosition(a.@gdObject.X() + (horizontal ? dx : 0), a.@gdObject.Y() + (horizontal ? 0 : dy), a.getZP());
            a.updateGDObject(0);
        }

        private GDGameLayer target(final String name) {
            final Object value = this.@arguments.get(name);
            if (!(value instanceof GDGameLayer)) {
                throw new IllegalArgumentException('Missing object ' + name);
            }
            return ((GDGameLayer) value);
        }

        private String propertyPath(final String behavior, final String property) {
            return '__behavior.' + behavior + '.' + property;
        }

        public String extension = '';

        public String behaviorType = '';

        private int opacity = 255;

        private int outlineOpacity = 255;

        private int outlineWidth;

        private String fillColor = '255;255;255';

        private String outlineColor = '0;0;0';

        public void defaultValue(final String key, final String type, final String value) throws Exception {
            final String path = this.propertyPath(String.valueOf(this.@arguments.get('Behavior')), key);
            final GDGameLayer owner = this.target('Object');
            if (!this.@variables.has(owner.@gdObject, path)) {
                final Object initial;
                if (type.equals('Number')) {
                    // Some numeric property defaults are serialized with a decimal comma.
                    initial = value.isEmpty() ? 0.0d : Double.parseDouble(value.replace((',' as char), ('.' as char)));
                } else if (type.equals('Boolean')) {
                    initial = Boolean.valueOf(value);
                } else {
                    initial = value;
                }
                this.@variables.set(owner.@gdObject, path, initial);
            }
        }

        private String fieldPath(final String key) {
            return this.propertyPath(String.valueOf(this.@arguments.get('Behavior')), key);
        }

        private boolean hasBehaviorField(final String key) throws Exception {
            return this.@arguments.containsKey('Behavior') && this.@arguments.get('Object') instanceof GDGameLayer && this.@variables.has(this.target('Object').@gdObject, this.fieldPath(key));
        }

        private Object behaviorField(final String key) throws Exception {
            return this.@variables.get(this.target('Object').@gdObject, this.fieldPath(key));
        }

        @Override
        @groovy.transform.PackageScope String text(final String value) throws Exception {
            final String expression = value.trim();
            if (!this.@arguments.containsKey(expression) && this.hasBehaviorField(expression)) {
                final Object field = this.behaviorField(expression);
                if (field instanceof String) {
                    return ((String) field);
                }
            }
            final int dot = expression.indexOf(((int) ('.' as char)));
            final int separator = expression.indexOf('::');
            if (dot > 0 && separator > dot && expression.endsWith('()') && expression.indexOf(((int) ('(' as char))) == expression.length() - 2 && this.@arguments.get(expression.substring(0, dot)) instanceof GDGameLayer && expression.indexOf(((int) (' ' as char))) < 0 && expression.indexOf(((int) ('+' as char))) < 0) {
                return String.valueOf(this.property(expression.replace('::this.gdUtil.', '::')));
            }
            return super.text(value);
        }

        private Object property(final String expression) throws Exception {
            final int dot = expression.indexOf(((int) ('.' as char)));
            final int marker = expression.indexOf('::');
            final String name = expression.substring(dot + 1, marker);
            final String behavior = String.valueOf(this.@arguments.getOrDefault(name, name));
            final GDGameLayer owner = this.target(expression.substring(0, dot));
            final String member = expression.substring(marker + 2, expression.length() - 2);
            if ('PlayingCard'.equals(behavior) || ('Behavior'.equals(name) && 'PlayingCard'.equals(this.behaviorType))) {
                if ('Value'.equals(member) || 'SuiteId'.equals(member) || 'Id'.equals(member)) {
                    return GDInstructionOperands.cardNumber(this.cardId(owner, behavior), member);
                }
            }
            if (member.equals('MaxSpeed')) {
                return this.@state.@platforms.maximumSpeed(owner);
            }
            if (member.startsWith('Property')) {
                return this.@variables.get(owner.@gdObject, this.propertyPath(behavior, member.substring(8)));
            }
            final String type = 'Behavior'.equals(name) && !this.behaviorType.isEmpty() ? this.behaviorType : behavior;
            final GDNode node = this.@game.extensionNode(this.extension + '__' + type + '__' + member + 'GDNode', this.registry);
            node.processExtensionParams(new Object[] {this, owner, behavior}, new int[3], new long[3], new float[3]);
            return node.getReturnValue();
        }

        @Override
        @groovy.transform.PackageScope double number(final String source) throws Exception {
            final String expression = source.trim().replace('::this.gdUtil.', '::').replace('this.gdUtil.', '');
            if (expression.startsWith('PlayingCard::')) {
                return super.number(expression);
            }
            if (this.hasBehaviorField(expression) && this.behaviorField(expression) instanceof Number) {
                return (((Number) this.behaviorField(expression))).doubleValue();
            }
            if (expression.startsWith('Inventories[')) {
                return super.number(this.structurePath(expression));
            }
            if (expression.startsWith('round(') && expression.endsWith(')')) {
                return Math.round(this.number(expression.substring(6, expression.length() - 1)));
            }
            if (expression.startsWith('RandomFloatInRange(') && expression.endsWith(')')) {
                final String args = expression.substring(19, expression.length() - 1);
                final int split = GDInstructionOperands.operator(args, ',');
                return this.@util.RandomFloatInRange(this.number(args.substring(0, split)), this.number(args.substring(split + 1)));
            }
            if (expression.startsWith('max(') && expression.endsWith(')')) {
                final String args = expression.substring(4, expression.length() - 1);
                final int split = GDInstructionOperands.operator(args, ',');
                return Math.max(this.number(args.substring(0, split)), this.number(args.substring(split + 1)));
            }
            // extension object uses the extension registry for its properties.
            final int dot = expression.indexOf(((int) ('.' as char)));
            if (dot > 0 && expression.indexOf('::') > dot && this.@arguments.get(expression.substring(0, dot)) instanceof GDGameLayer && expression.endsWith('()') && expression.indexOf(((int) ('(' as char))) == expression.length() - 2 && expression.indexOf(((int) ('*' as char))) < 0 && expression.indexOf(((int) ('/' as char))) < 0 && expression.indexOf(((int) ('+' as char))) < 0 && expression.indexOf(((int) ('-' as char))) < 0) {
                return (((Number) this.property(expression))).doubleValue();
            }
            return super.number(expression);
        }

        private void paintColor(final GDPrimitiveDrawing drawing, final String color, final int alpha) {
            final int first = color.indexOf(((int) (';' as char)));
            final int last = color.lastIndexOf(((int) (';' as char)));
            final int rgb = Integer.parseInt(color.substring(0, first)) * 65536 + Integer.parseInt(color.substring(first + 1, last)) * 256 + Integer.parseInt(color.substring(last + 1));
            drawing.addFillColor(BasicColorFactory.getInstance().createInstanceA(alpha << 24, rgb));
        }

        private void draw(final String kind, final String[] args) throws Exception {
            final GDPrimitiveDrawing drawing = ((GDPrimitiveDrawing) this.target(args[0]).@primitiveDrawing);
            switch (kind) {
                case 'FillOpacity':
                    this.@opacity = ((int) this.number(args[2]));
                    return;
                case 'OutlineOpacity':
                    this.@outlineOpacity = ((int) this.number(args[2]));
                    return;
                case 'OutlineSize':
                    this.@outlineWidth = ((int) this.number(args[2]));
                    return;
                case 'FillColor':
                    this.@fillColor = this.color(args[1]);
                    return;
                case 'OutlineColor':
                    this.@outlineColor = this.color(args[1]);
                    return;
                case 'Rectangle':
                    final int x = ((int) this.number(args[1]));
                    final int y = ((int) this.number(args[2]));
                    final int right = ((int) this.number(args[3]));
                    final int bottom = ((int) this.number(args[4]));
                    final int border = this.outlineWidth;
                    if (border > 0) {
                        this.paintColor(drawing, this.outlineColor, this.outlineOpacity);
                        drawing.addFillRectangle(x, y, right, bottom);
                    }
                    this.paintColor(drawing, this.fillColor, this.opacity);
                    drawing.addFillRectangle(x + border, y + border, right - border, bottom - border);
                    return;
                case 'Circle':
                    final int cx = ((int) this.number(args[1]));
                    final int cy = ((int) this.number(args[2]));
                    final int radius = ((int) this.number(args[3]));
                    this.paintColor(drawing, this.fillColor, this.opacity);
                    for (int row = -radius; row <= radius; row++) {
                        final int chord = ((int) Math.sqrt(((double) radius) * radius - ((double) row) * row));
                        drawing.addFillRectangle(cx - chord, cy + row, cx + chord + 1, cy + row + 1);
                    }
                    return;
                default:
                    throw new UnsupportedOperationException('Primitive drawing ' + kind);
            }
        }

        private String color(final String arg) throws Exception {
            return arg.contains('::') ? String.valueOf(this.property(arg.replace('::this.gdUtil.', '::'))) : this.text(arg);
        }

        public void action(final String type, final boolean inverted, final String[] parameters) throws Exception {
            if (this.receiverDeleted) {
                return;
            }
            switch (type) {
                case 'PlayingCard::PlayingCard::SetCardId':
                    this.setCardId(this.target(parameters[0]), String.valueOf(this.@arguments.getOrDefault(parameters[1], parameters[1])), this.number(parameters[2]));
                    return;
                case 'Tween::TweenBehavior::AddObjectWidthTween2':
                case 'Tween::TweenBehavior::AddObjectHeightTween2':
                    this.@state.@tweens.startSize(this.target(parameters[0]), this.text(parameters[2]), type.endsWith('WidthTween2'), this.number(parameters[3]), this.text(parameters[4]), this.@state.sceneTime(), ((long) (1000 * this.number(parameters[5]))), this.truth(parameters[6]));
                    return;
                case 'TextObject::ChangeColor':
                    this.target(parameters[0]).textStyle().@color = GDRichText.rgb(this.text(parameters[1]));
                    return;
                case 'TextObject::ShowShadow':
                    this.target(parameters[0]).textStyle().@shadow = 'yes'.equals(parameters[1]) || Boolean.parseBoolean(parameters[1]);
                    return;
                case 'TextObject::SetOutline':
                    final GDRichText outline = this.target(parameters[0]).textStyle();
                    outline.@outline = GDRichText.rgb(this.text(parameters[1]));
                    outline.@outlineWidth = ((int) this.number(parameters[2]));
                    return;
                case 'TextObject::SetShadow':
                    final GDRichText shadow = this.target(parameters[0]).textStyle();
                    shadow.@shadowColor = GDRichText.rgb(this.text(parameters[1]));
                    shadow.@distance = ((int) this.number(parameters[3]));
                    shadow.@direction = this.number(parameters[4]);
                    return;
                case 'TextObject::Text::SetFontSize':
                    this.target(parameters[0]).textStyle().@size = Math.max(1, ((int) this.number(parameters[2])));
                    return;
                case 'TextObject::String':
                    final GDGameLayer label = this.target(parameters[0]);
                    final String content = this.text(parameters[2]);
                    label.setText('+'.equals(parameters[1]) ? label.Text() + content : content);
                    return;
                case 'TiledSpriteObject::Opacity':
                case 'SetX':
                case 'SetY':
                    final String eventAction = type.equals('SetX') ? 'MettreX' : type.equals('SetY') ? 'MettreY' : type.equals('TiledSpriteObject::Opacity') ? 'Opacity' : type;
                    final String[] actionArgs = Arrays.copyOf(parameters, parameters.length);
                    if (type.equals('SetX') || type.equals('SetY')) {
                        actionArgs[2] = Double.toString(this.number(parameters[2]));
                    }
                    final GDInstruction action = new GDInstruction(this.@scene, this.@game, new BasicArrayList[0], eventAction, false, actionArgs);
                    action.@arguments.putAll(this.@arguments);
                    action.execute();
                    return;
                case 'RotateTowardAngle':
                    final GDGameLayer turning = this.target(parameters[0]);
                    final double difference = Math.IEEEremainder(this.number(parameters[1]) - turning.@gdObject.Angle(), 360.0d);
                    final double speedLimit = Math.abs(this.number(parameters[2]));
                    final double maxTurn = speedLimit == 0 ? 180 : speedLimit * this.@util.TimeDelta();
                    this.@state.@eventForces.rotate(turning, Math.max(-maxTurn, Math.min(maxTurn, difference)));
                    return;
                case 'SetAngle':
                    final GDGameLayer rotated = this.target(parameters[0]);
                    rotated.@gdObject.setAngle(((short) Math.round(this.number(parameters[2]))), rotated);
                    return;
                case 'AddForceTowardPosition':
                case 'RotateTowardPosition':
                    final GDGameLayer aimed = this.target(parameters[0]);
                    final double dx = this.number(parameters[1]) - aimed.@gdObject.CenterX();
                    final double dy = this.number(parameters[2]) - aimed.@gdObject.CenterY();
                    if (dx == 0 && dy == 0) {
                        return;
                    }
                    final double direction = Math.toDegrees(Math.atan2(dy, dx));
                    if ('AddForceTowardPosition'.equals(type)) {
                        this.@state.@eventForces.add(aimed, direction, this.number(parameters[3]));
                    } else {
                        final double current = aimed.@gdObject.Angle();
                        final double speed = Math.abs(this.number(parameters[3]));
                        final double limit = speed == 0 ? 180 : speed * this.@util.TimeDelta();
                        final double turn = Math.IEEEremainder(direction - current, 360);
                        aimed.@gdObject.setAngle(((short) Math.round(current + Math.max(-limit, Math.min(limit, turn)))), aimed);
                    }
                    return;
                case 'AddForceAL':
                    this.@state.@eventForces.add(this.target(parameters[0]), this.number(parameters[1]), this.number(parameters[2]));
                    return;
                case 'ClearForces':
                case 'Arreter':
                    this.@state.@eventForces.stop(this.target(parameters[0]));
                    return;
                case 'SetNumberVariable':
                    if (this.hasBehaviorField(parameters[0])) {
                        this.assign(this.target('Object').@gdObject, this.fieldPath(parameters[0]), parameters[1], parameters[2]);
                        return;
                    }
                    this.assign(parameters[0], parameters[1], parameters[2]);
                    return;
                case 'SetBooleanVariable':
                    if (this.hasBehaviorField(parameters[0])) {
                        this.@variables.set(this.target('Object').@gdObject, this.fieldPath(parameters[0]), this.truth(parameters[1]));
                        return;
                    }
                    break;
                case 'SetStringVariable':
                    if (!this.hasBehaviorField(parameters[0]) && '='.equals(parameters[1])) {
                        this.@variables.set(this.@scene, this.indexedPath(parameters[0]), this.text(parameters[2]));
                        return;
                    }
                    if (this.hasBehaviorField(parameters[0])) {
                        final String prefix = '+'.equals(parameters[1]) ? String.valueOf(this.behaviorField(parameters[0])) : '';
                        this.@variables.set(this.target('Object').@gdObject, this.fieldPath(parameters[0]), prefix + this.text(parameters[2]));
                        return;
                    }
                    break;
                case 'PlaySound':
                    this.@game.playExtensionSound(parameters[1]);
                    return;
                case 'SceneVariablePushNumber':
                case 'SceneVariableRemoveAt':
                case 'GlobalVariableRemoveAt':
                case 'GlobalVariablePushString':
                case 'PushStringToObjectVariable':
                case 'CopyVariableToArgument':
                case 'CopyVariableToArgument2':
                case 'CopyArgumentToVariable':
                case 'CopyArgumentToVariable2':
                case 'SetZOrder':
                case 'VariableRemoveChild':
                    final String operation = 'CopyArgumentToVariable'.equals(type) ? 'CopyArgumentToVariable2' : type;
                    final boolean copyOut = type.equals('CopyVariableToArgument') || type.equals('CopyVariableToArgument2');
                    final String[] operands = copyOut ? new String[] {parameters[0], this.indexedPath(parameters[1])} : parameters;
                    final GDInstruction instruction = new GDInstruction(this.@scene, this.@game, new BasicArrayList[0], operation, false, operands);
                    instruction.@arguments.putAll(this.@arguments);
                    instruction.execute();
                    return;
                case 'ResetTimer':
                    this.@state.resetTimer(this.text(parameters[1]));
                    return;
                case 'RemoveTimer':
                    this.@state.removeTimer(this.text(parameters[1]));
                    return;
                case 'ModVarGlobal':
                    this.assign(this.@game, this.indexedPath(parameters[0]), parameters[1], parameters[2]);
                    return;
                case 'ModVarGlobalTxt':
                    {
                        final String path = this.indexedPath(parameters[0]);
                        final String before = '+'.equals(parameters[1]) && this.@variables.has(this.@game, path) ? this.@variables.get(this.@game, path).toString() : '';
                        this.@variables.set(this.@game, path, before + this.text(parameters[2]));
                        return;
                    }
                case 'SetGlobalVariableAsBoolean':
                    this.@variables.set(this.@game, this.indexedPath(parameters[0]), this.truth(parameters[1]));
                    return;
                case 'ResetObjectTimer':
                    this.@state.resetObjectTimer(this.target(parameters[0]), this.text(parameters[1]));
                    return;
                case 'RemoveObjectTimer':
                    this.@state.removeObjectTimer(this.target(parameters[0]), this.text(parameters[1]));
                    return;
                case 'SetReturnBoolean':
                    this.@returned = this.truth(parameters[0]);
                    this.@hasReturn = true;
                    return;
                case 'SetReturnString':
                    this.@returned = this.text(parameters[0]);
                    this.@hasReturn = true;
                    return;
                case 'EnableEffect':
                case 'SetEffectStringParameter':
                    final GDInstruction effect = new GDInstruction(this.@scene, this.@game, new BasicArrayList[0], type, false, parameters);
                    effect.@arguments.putAll(this.@arguments);
                    effect.execute();
                    return;
                case 'SetSceneVariableAsBoolean':
                    this.@variables.set(this.@scene, this.indexedPath(parameters[0]), this.truth(parameters[1]));
                    return;
                case 'Create':
                    final String name = parameters[1];
                    if (!this.factories.containsKey(name)) {
                        throw new IllegalArgumentException('No creation binding for ' + name);
                    }
                    final GDGameLayer created = this.factories.get(name).create(this.@state, ((int) this.number(parameters[2])), ((int) this.number(parameters[3])), this.text(parameters[4]));
                    this.layers(name).add(created);
                    this.select(name, created);
                    return;
                case 'ChangeWidth':
                case 'ChangeHeight':
                    final GDGameLayer target = this.target(parameters[0]);
                    final int size = ((int) this.number(parameters[2]));
                    if (!'='.equals(parameters[1])) {
                        throw new UnsupportedOperationException(type + ' ' + parameters[1]);
                    }
                    target.@gdObject.updateSize(type.equals('ChangeWidth') ? size : target.@gdObject.@width, type.equals('ChangeHeight') ? size : target.@gdObject.@height);
                    target.updateSize();
                    return;
                case 'Delete':
                    for (final GDGameLayer anyType : this.layers(parameters[0])) {
                        if (!anyType.isDestroyed()) {
                            anyType.setDestroyed(true);
                        }
                    }
                    this.layers(parameters[0]).clear();
                    if ('Object'.equals(parameters[0]) && this.@arguments.containsKey('Behavior')) {
                        this.@receiverDeleted = true;
                    }
                    this.@arguments.remove(parameters[0]);
                    return;
                case 'TopDownMovementBehavior::SimulateLeftKey':
                case 'TopDownMovementBehavior::SimulateRightKey':
                case 'TopDownMovementBehavior::SimulateUpKey':
                case 'TopDownMovementBehavior::SimulateDownKey':
                    this.@state.@topDown.control(this.target(parameters[0]), type.substring(type.indexOf('::Simulate') + 10, type.length() - 3));
                    return;
                case 'PlatformBehavior::SimulateRightKey':
                case 'PlatformBehavior::SimulateLeftKey':
                    this.@state.@platforms.control(this.target(parameters[0]), type.endsWith('RightKey') ? 'Right' : 'Left');
                    return;
                case 'PlatformBehavior::MaxSpeed':
                    this.@state.@platforms.setMaximumSpeed(this.target(parameters[0]), this.number(parameters[3]));
                    return;
                case 'PlatformBehavior::IgnoreDefaultControls':
                    this.@state.@platforms.ignoreControls(this.target(parameters[0]), this.truth(parameters[2]));
                    return;
                case 'PlatformBehavior::ChangePlatformType':
                    this.@state.@platforms.jumpThrough(this.target(parameters[0]), 'Jumpthru'.equals(this.text(parameters[2])));
                    return;
                case 'SetBooleanObjectVariable':
                case 'SetObjectVariableAsBoolean':
                    this.@variables.set(this.target(parameters[0]).@gdObject, parameters[1], this.truth(parameters[2]));
                    return;
                case 'SeparateFromObjects':
                    for (final GDGameLayer other : this.layers(parameters[1])) {
                        this.separate(this.target(parameters[0]), other);
                    }
                    return;
                case 'SetStringObjectVariable':
                    final GDGameLayer ownerLayer = this.target(parameters[0]);
                    final String fieldName = this.indexedPath(parameters[1]);
                    final String prefix = '+'.equals(parameters[2]) && this.@variables.has(ownerLayer.@gdObject, fieldName) ? String.valueOf(this.@variables.get(ownerLayer.@gdObject, fieldName)) : '';
                    this.@variables.set(ownerLayer.@gdObject, fieldName, prefix + this.text(parameters[3]));
                    return;
                case 'SetNumberObjectVariable':
                case 'ModVarObjet':
                    this.assign(this.target(parameters[0]).@gdObject, parameters[1], parameters[2], parameters[3]);
                    return;
                default:
                    break;
            }
            if (type.startsWith('PrimitiveDrawing::')) {
                this.draw(type.substring('PrimitiveDrawing::'.length()), parameters);
                return;
            }
            if (type.equals('Montre') || type.equals('Cache') || type.equals('Show') || type.equals('Hide')) {
                this.target(parameters[0]).setVisible(type.equals('Montre') || type.equals('Show'));
                return;
            }
            final int separator = type.lastIndexOf('::');
            if (separator > 0) {
                final String member = type.substring(separator + 2);
                if (member.startsWith('SetProperty') && parameters.length == 3) {
                    final String behavior = String.valueOf(this.@arguments.getOrDefault(parameters[1], parameters[1]));
                    final String path = this.propertyPath(behavior, member.substring('SetProperty'.length()));
                    this.@variables.set(this.target(parameters[0]).@gdObject, path, this.truth(parameters[2]));
                    return;
                }
                if (member.startsWith('SetProperty') && parameters.length == 4) {
                    final String behavior = String.valueOf(this.@arguments.getOrDefault(parameters[1], parameters[1]));
                    final String path = this.propertyPath(behavior, member.substring('SetProperty'.length()));
                    final Object owner = this.target(parameters[0]).@gdObject;
                    if (this.@variables.get(owner, path) instanceof String) {
                        this.@variables.set(owner, path, this.text(parameters[3]));
                    } else {
                        this.assign(owner, path, parameters[2], parameters[3]);
                    }
                    return;
                }
                if (parameters.length >= 4 && parameters[2].equals('=')) {
                    final GDNode node = this.@game.extensionNode(type.replace('::', '__') + 'GDNode', this.registry);
                    final Object[] objects = new Object[] {this, this.target(parameters[0]), parameters[1], Double.valueOf(this.number(parameters[3]))};
                    node.processExtensionParams(objects, new int[4], new long[4], new float[4]);
                    return;
                }
            }
            if (type.startsWith(this.extension + '::')) {
                this.dispatch(type, parameters);
                return;
            }
            throw new UnsupportedOperationException('Extension action ' + type);
        }

        public void setResult(final String expression) throws Exception {
            this.@result = this.number(expression);
        }

    }

}


