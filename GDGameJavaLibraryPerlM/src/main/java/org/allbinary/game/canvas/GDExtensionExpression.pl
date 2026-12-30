# Generated Code Do Not Modify

# Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
package org::allbinary::game::canvas::GDExtensionExpression;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Scalar::Util ();
use parent -norequire,'org::allbinary::game::layout::GDNode';


sub _init_fields {
    my ($self) = @_;
    $self->{game} = undef unless exists $self->{game};
    $self->{registry} = undef unless exists $self->{registry};
    $self->{names} = undef unless exists $self->{names};
    $self->{result} = 0;
}


sub new {
    my ($class, $id, $game, $registry, $names) = @_;
    my $self = $class->SUPER::new($id);
    _init_fields($self);
        # super(...) made $self above
        $self->{game} = $game;
        $self->{names} = $names;
        $self->{registry} = $registry;
    return $self;
}


sub processExtensionParams {
    my ($self, $objects, $ints, $longs, $floats) = @_;
    return $self->SUPER::processExtensionParams(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processExtensionParams');
        my $frame = 'org::allbinary::game::canvas::Frame'->new(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current(), $self->{game}, $self->{registry});
        if (defined($objects) && scalar(@{$objects}) > 0 && (Scalar::Util::blessed($objects->[0]) && $objects->[0]->isa('java::util::HashMap'))) {
            for my $entry (@{java::lang::Object::jforeach(($objects->[0])->entrySet())}) {
                if ((Scalar::Util::blessed($entry->getValue()) && $entry->getValue()->isa('org::allbinary::game::layer::GDGameLayer'))) {
                    $frame->bind(("" . (($entry->getKey() // 'null'))), $entry->getValue());
                }
            }
        }
        for (my $i = 1; $i < scalar(@{$self->{names}}); $i++) {
            if (defined($objects) && $i < scalar(@{$objects}) && defined($objects->[$i])) {
                $frame->bind($self->{names}->[$i], $objects->[$i]);
            } elsif (defined($ints) && $i < scalar(@{$ints})) {
                $frame->bind($self->{names}->[$i], $ints->[$i]);
            }
        }
        try {
            if (defined($objects) && scalar(@{$objects}) > 0 && (Scalar::Util::blessed($objects->[0]) && $objects->[0]->isa('ARRAY'))) {
                for my $entry (@{java::lang::Object::jforeach($objects->[0])}) {
                    $frame->defaultValue($entry->[0], $entry->[1], $entry->[2]);
                }
            }
            $self->evaluate($frame);
            $self->{result} = ($frame->{hasReturn} ? $frame->{returned} : ("" . (java::lang::Object::jdouble_text($frame->{result}))));
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $problem = $jexception;
            die java::lang::Throwable::jnew('java::lang::IllegalStateException', $problem);
            } else { die $jexception; }}
}


# throws Exception
sub applyTo {
    my ($self, $caller, $layer, $defaults) = @_;
    return $self->SUPER::applyTo(@_[1..$#_]) if (@_ != 4 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::applyTo');
        my $args = [(undef) x (scalar(@{$self->{names}}))];
        $args->[0] = $defaults;
        $args->[1] = $layer;
        $args->[2] = $caller->p(1);
        for (my $i = 3; $i < scalar(@{$args}); $i++) {
            my $argument = $caller->p((((($i - 1) & 4294967295) ^ 2147483648) - 2147483648));
            if ($self->numericParameter($i)) {
                $args->[$i] = ("" . (java::lang::Object::jdouble_text($caller->n((((($i - 1) & 4294967295) ^ 2147483648) - 2147483648)))));
            } else {
                $args->[$i] = $argument;
            }
        }
        $self->processExtensionParams($args, [(0) x (scalar(@{$args}))], [(0) x (scalar(@{$args}))], [(0.0) x (scalar(@{$args}))]);
}


# throws Exception
sub processBehavior {
    my ($self, $scene, $params, $types, $index, $picks, @factories) = @_; my $factories = (scalar(@factories) == 1 && ref($factories[0]) eq 'ARRAY') ? $factories[0] : [@factories];
        my $frame = 'org::allbinary::game::canvas::Frame'->new($scene, $self->{game}, $self->{registry});
        my $layers = 'java::util::ArrayList'->new();
        $frame->{context} = $picks;
        $frame->collect($params->[0], $layers);
        for (my $i = 0; $i < $layers->size(); $i++) {
            my $layer = $layers->get($i);
            if ($index >= 0 && $i != $index) {
                next;
            }
            if (scalar(@{$picks}) > 0 && !('org::allbinary::game::canvas::GDExtensionExpression'->contains($picks, $layer)) && 'org::allbinary::game::canvas::GDExtensionExpression'->hasSelection($picks, $layers)) {
                next;
            }
            my $args = [(undef) x (scalar(@{$self->{names}}))];
            $args->[1] = $layer;
            for (my $p = 1; $p < scalar(@{$types}) && $p < scalar(@{$params}); (++$p > 2147483647 && ($p = -2147483648))) {
                if ((("objectListOrEmptyIfJustDeclared" eq ($types->[$p] // "\x{110000}")) || ("objectList" eq ($types->[$p] // "\x{110000}"))) && scalar(@{$factories}) > 0) {
                    $args->[$p + 1] = $factories->[0];
                } elsif (("expression" eq ($types->[$p] // "\x{110000}"))) {
                    $args->[$p + 1] = ("" . (java::lang::Object::jdouble_text($frame->number($params->[$p]))));
                } else {
                    $args->[$p + 1] = $frame->text($params->[$p]);
                }
            }
            if (scalar(@{$args}) == ((((scalar(@{$types}) + 2) & 4294967295) ^ 2147483648) - 2147483648) && ("Value" eq ($self->{names}->[scalar(@{$self->{names}}) - 1] // "\x{110000}")) && scalar(@{$params}) > scalar(@{$types})) {
                my $valueIndex = (("=" eq ($params->[scalar(@{$types}) - 1] // "\x{110000}")) ? scalar(@{$types}) : ((((scalar(@{$types}) + 1) & 4294967295) ^ 2147483648) - 2147483648));
                if ($valueIndex < scalar(@{$params})) {
                    do { my $ja = $args; my $ji = scalar(@{$args}) - 1; $ja->[$ji] = $frame->number($params->[$valueIndex]) };
                }
            }
            $self->processExtensionParams($args, [(0) x (scalar(@{$args}))], [(0) x (scalar(@{$args}))], [(0.0) x (scalar(@{$args}))]);
        }
        return 1;
}


sub contains {
    my ($class, $picks, $layer) = @_;
        for my $picked (@{java::lang::Object::jforeach($picks)}) {
            if (java::lang::Object::jsame($picked, $layer)
            ) {
                return 1;
            }
        }
        return 0;
}


sub hasSelection {
    my ($class, $picks, $layers) = @_;
        for my $picked (@{java::lang::Object::jforeach($picks)}) {
            if ($layers->contains($picked)) {
                return 1;
            }
        }
        return 0;
}


# throws Exception
sub initializeBehavior {
    my ($self, $layers, $behavior, $defaults) = @_;
    return $self->SUPER::initializeBehavior(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::initializeBehavior');
        my $variables = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->{variables};
        my $initialized = "__behavior." . ($behavior // 'null') . ".__initialized";
        for (my $i = 0; $i < $layers->size(); $i++) {
            my $layer = $layers->get($i);
            if ($variables->has($layer->{gdObject}, $initialized)) {
                next;
            }
            my $parameters = [$defaults, $layer, $behavior];
            $self->processExtensionParams($parameters, [(0) x (3)], [(0) x (3)], [(0.0) x (3)]);
            $variables->set($layer->{gdObject}, $initialized, 1);
        }
}


sub stepBehavior {
    my ($self, $layers, $behavior, $defaults) = @_;
    return $self->SUPER::stepBehavior(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::stepBehavior');
        for (my $i = 0; $i < $layers->size(); $i++) {
            my $layer = $layers->get($i);
            if (!(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->enabled($layer, $behavior))) {
                next;
            }
            my $parameters = [$defaults, $layer, $behavior];
            $self->processExtensionParams($parameters, [(0) x (3)], [(0) x (3)], [(0.0) x (3)]);
        }
}


sub operatorGetter {
    my ($self) = @_;
    return $self->SUPER::operatorGetter(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::operatorGetter');
        return "";
}


sub numericParameter {
    my ($self, $position) = @_;
    return $self->SUPER::numericParameter(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::numericParameter');
        return 0;
}


# throws Exception
sub evaluate {
    my ($self, $frame) = @_;
    return $self->SUPER::evaluate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::evaluate');
        die java::lang::Throwable::jnew('java::lang::UnsupportedOperationException', "Missing expression body");
}


sub getReturnValue {
    my ($self) = @_;
    return $self->SUPER::getReturnValue(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getReturnValue');
        return $self->{result};
}
{
    package org::allbinary::game::canvas::Frame;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Scalar::Util ();
    use parent -norequire,'org::allbinary::game::canvas::GDInstructionOperands';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{groups} = 'java::util::HashMap'->new();
        $self->{factories} = 'java::util::HashMap'->new();
        $self->{iterationCount} = 0 unless exists $self->{iterationCount};
        $self->{result} = 0.0 unless exists $self->{result};
        $self->{returned} = 0;
        $self->{hasReturn} = 0 unless exists $self->{hasReturn};
        $self->{receiverDeleted} = 0 unless exists $self->{receiverDeleted};
        $self->{registry} = undef unless exists $self->{registry};
        $self->{extension} = "";
        $self->{behaviorType} = "";
        $self->{opacity} = 255;
        $self->{outlineOpacity} = 255;
        $self->{outlineWidth} = 0 unless exists $self->{outlineWidth};
        $self->{fillColor} = "255;255;255";
        $self->{outlineColor} = "0;0;0";
    }
    

    sub canContinue {
        my ($self) = @_;
        return $self->SUPER::canContinue(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::canContinue');
            if ((++$self->{iterationCount} > 2147483647 ? ($self->{iterationCount} = -2147483648) : $self->{iterationCount}) > 1000000) {
                die java::lang::Throwable::jnew('java::lang::IllegalStateException', "Extension loop did not finish");
            }
            return 1;
    }
    

    # throws Exception
    sub repetitions {
        my ($self, $expression) = @_;
        return $self->SUPER::repetitions(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::repetitions');
            return List::Util::max(0, java::lang::Object::jd2i($self->number($expression)));
    }
    

    # throws Exception
    sub indexedPath {
        my ($self, $path) = @_;
        return $self->SUPER::indexedPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::indexedPath');
            my $start = index($path, "[");
            if ($start < 0) {
                return $path;
            }
            my $result = 'java::lang::StringBuilder'->new((($start) <= length($path) && ($start) >= 0 ? substr($path, 0, ($start)) : java::lang::Object::jsubstring($path, 0, ($start))));
            while ($start >= 0) {
                my $end = index($path, "]", (((($start + 1) & 4294967295) ^ 2147483648) - 2147483648));
                if ($end < 0) {
                    die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $path);
                }
                my $key = (($start + 1) >= 0 && ($end) <= length($path) && ($start + 1) <= ($end) ? substr($path, ($start + 1), ($end) - ($start + 1)) : java::lang::Object::jsubstring($path, ($start + 1), ($end)));
                if ((index($key, "GetArgumentAsString(") >= 0)) {
                    $result->append(".")->append($self->text($key));
                } elsif ((Scalar::Util::blessed($self->{arguments}->get($key)) && $self->{arguments}->get($key)->isa('String'))) {
                    $result->append(".")->append($self->{arguments}->get($key));
                } else {
                    $result->append(".")->append(java::lang::Object::jd2i($self->number($key)));
                }
                $start = index($path, "[", (((($end + 1) & 4294967295) ^ 2147483648) - 2147483648));
                $result->append($path, (((($end + 1) & 4294967295) ^ 2147483648) - 2147483648), ($start < 0 ? length($path) : $start));
            }
            return java::lang::Object::jstring($result);
    }
    

    sub new {
        my ($class, $scene, $game, $registry) = @_;
        @{$java::lang::Object::jpre{$class}}{'iterationCount', 'result', 'hasReturn', 'receiverDeleted', 'opacity', 'outlineOpacity', 'outlineWidth'} = (0, 0.0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new($scene, $game);
        _init_fields($self);
            # super(...) made $self above
            $self->{registry} = $registry;
        return $self;
    }
    

    sub bind {
        my ($self, $name, $value) = @_;
        return $self->SUPER::bind(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::bind');
            my $layers = 'java::util::ArrayList'->new();
            if ((Scalar::Util::blessed($value) && $value->isa('org::allbinary::game::canvas::GDExtensionObjectList'))) {
                my $factory = $value;
                $self->{factories}->put($name, $factory);
                $self->bind($name, $factory->{instances});
                return;
            }
            if ((Scalar::Util::blessed($value) && $value->isa('org::allbinary::util::BasicArrayList'))) {
                my $group = $value;
                for (my $i = 0; $i < $group->size(); $i++) {
                    $layers->add($group->get($i));
                }
            } elsif ((ref($value) eq 'ARRAY')) {
                for my $layer (@{java::lang::Object::jforeach($value)}) {
                    if (defined($layer)) {
                        $layers->add($layer);
                    }
                }
            } elsif ((Scalar::Util::blessed($value) && $value->isa('org::allbinary::game::layer::GDGameLayer'))) {
                $layers->add($value);
            } else {
                $self->{arguments}->put($name, $value);
                return;
            }
            $self->{groups}->put($name, $layers);
            if (!($layers->isEmpty())) {
                $self->select($name, $layers->get(0));
            }
    }
    

    sub layers {
        my ($self, $name) = @_;
        return $self->SUPER::layers(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::layers');
            if (!($self->{groups}->containsKey($name))) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "No object argument " . ($name // 'null'));
            }
            return $self->{groups}->get($name);
    }
    

    sub snapshot {
        my ($self, $name) = @_;
        return $self->SUPER::snapshot(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::snapshot');
            return 'java::util::ArrayList'->new($self->layers($name));
    }
    

    sub select {
        my ($self, $name, $layer) = @_;
        return $self->SUPER::select(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::select');
            $self->{arguments}->put($name, $layer);
    }
    

    # throws Exception
    sub collect {
        my ($self, $name, $list) = @_;
        return $self->SUPER::collect(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::collect');
            if ($self->{groups}->containsKey($name)) {
                $list->clear();
                if ((Scalar::Util::blessed($self->{arguments}->get($name)) && $self->{arguments}->get($name)->isa('org::allbinary::game::layer::GDGameLayer'))) {
                    $list->add($self->{arguments}->get($name));
                }
            } else {
                $self->SUPER::collect($name, $list);
            }
    }
    

    # throws Exception
    sub countInstances {
        my ($self, $name, $picked) = @_;
        return $self->SUPER::countInstances(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::countInstances');
            if ($self->{groups}->containsKey($name)) {
                return $self->{groups}->get($name)->size();
            }
            return (((($self->SUPER::countInstances($name, $picked)) & 4294967295) ^ 2147483648) - 2147483648);
    }
    

    # throws Exception
    sub childKeys {
        my ($self, $source) = @_;
        return $self->SUPER::childKeys(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::childKeys');
            my $keys = 'java::util::ArrayList'->new();
            my $container = $self->{variables}->get($self->{scene}, $source);
            if ((Scalar::Util::blessed($container) && $container->isa('java::util::Map'))) {
                for my $key (@{java::lang::Object::jforeach(($container)->keySet())}) {
                    $keys->add(("" . (($key // 'null'))));
                }
            } elsif (ref($container)->isArray()) {
                for (my $i = 0; $i < 'java::lang::reflect::Array'->getLength($container); $i++) {
                    $keys->add(("" . ($i)));
                }
            }
            return $keys;
    }
    

    # throws Exception
    sub bindChild {
        my ($self, $source, $key, $keyName, $valueName) = @_;
        return $self->SUPER::bindChild(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::bindChild');
            my $container = $self->{variables}->get($self->{scene}, $source);
            my $child = ((Scalar::Util::blessed($container) && $container->isa('java::util::Map')) ? ($container)->get($key) : 'java::lang::reflect::Array'->get($container, java::lang::Object::jparse_int($key)));
            if (!((length($keyName) == 0))) {
                $self->{arguments}->put($keyName, $key);
            }
            if (!((length($valueName) == 0))) {
                $self->{arguments}->put($valueName, $child);
            }
    }
    

    # throws Exception
    sub animateClones {
        my ($self) = @_;
        return $self->SUPER::animateClones(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::animateClones');
            my $source = $self->target("Object");
            if ($source->isDestroyed()) {
                return;
            }
            my $shadows = $self->{state}->{shadows}->get($source);
            if (!defined($shadows)) {
                $shadows = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDShadowClones'} // java::lang::Object::jload('org::allbinary::game::canvas::GDShadowClones'))->new($source);
                $self->{state}->{shadows}->put($source, $shadows);
            }
            $shadows->animate(do { my $jc = $self->{state}; $jc }, $self->{factories}->get("Clone"), java::lang::Object::jd2i($self->number("ClonesCount")), java::lang::Object::jd2i($self->number("FramesGap")), $self->number("OpacityStart"), $self->number("OpacityEnd"), $self->number("ScaleEnd"), java::lang::Object::jequals(1, $self->behaviorField("MatchScaleX")), java::lang::Object::jequals(1, $self->behaviorField("MatchScaleY")), java::lang::Object::jequals(1, $self->behaviorField("MatchAngle")), java::lang::Object::jequals(1, $self->behaviorField("MatchAnimation")), java::lang::Object::jequals(1, $self->behaviorField("MatchAnimationFrame")), java::lang::Object::jequals(1, $self->behaviorField("MatchHorizontalFlip")), java::lang::Object::jequals(1, $self->behaviorField("MatchVerticalFlip")));
    }
    

    # throws Exception
    sub snapPointyGrid {
        my ($self) = @_;
        return $self->SUPER::snapPointyGrid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::snapPointyGrid');
            my $width = $self->number("CellWidth");
            my $height = $self->number("CellHeight");
            if ($width <= 0.0 || $height <= 0.0) {
                return;
            }
            my $offsetX = $self->number("OffsetX");
            my $offsetY = $self->number("OffsetY");
            for my $layer (@{java::lang::Object::jforeach($self->layers("Object"))}) {
                my $z = do { my $jl = ($layer->{gdObject}->Y() - $offsetY) * 4.0; my $jr = (3.0 * $height); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                my $x = do { my $jl = ($layer->{gdObject}->X() - $offsetX); my $jr = $width; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } - 0.5 * $z;
                my $y = -$x - $z;
                my $column = POSIX::floor($x + 0.5);
                my $row = POSIX::floor($z + 0.5);
                my $diagonal = POSIX::floor($y + 0.5);
                my $dx = abs($column - $x);
                my $dy = abs($diagonal - $y);
                my $dz = abs($row - $z);
                if ($dx > $dy && $dx > $dz) {
                    $column = -$diagonal - $row;
                } elsif ($dy <= $dz) {
                    $row = -$column - $diagonal;
                }
                my $px = int(java::lang::Object::jround_long(($column + $row * 0.5) * $width + $offsetX));
                my $py = int(java::lang::Object::jround_long($row * 0.75 * $height + $offsetY));
                $layer->setPosition($px, $py, $layer->getZP());
                $layer->updateGDObject(0);
            }
    }
    

    sub setNoiseFrequency {
        my ($self) = @_;
        return $self->SUPER::setNoiseFrequency(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setNoiseFrequency');
            my $name = (substr($self->{extension} // 'null', 0) // 'null') . "/" . ($self->{arguments}->get("Name") // 'null');
            $self->{state}->{noiseFrequencies}->put($name, (("" . (($self->{arguments}->get("Frequency") // 'null'))) + 0));
    }
    

    sub readNoiseFrequency {
        my ($self) = @_;
        return $self->SUPER::readNoiseFrequency(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::readNoiseFrequency');
            my $name = (substr($self->{extension} // 'null', 0) // 'null') . "/" . ($self->{arguments}->get("Name") // 'null');
            $self->{result} = $self->{state}->{noiseFrequencies}->getOrDefault($name, 0.0);
    }
    

    # throws Exception
    sub assign_j3 {
        my ($self, $path, $op, $source) = @_;
            $self->assign(do { my $jc = $self->{scene}; $jc }, $self->indexedPath($path), $op, $source);
    }
    

    # throws Exception
    sub assign_j4 {
        my ($self, $owner, $path, $op, $source) = @_;
            my $right = $self->number($source);
            if (("=" eq ($op // "\x{110000}"))) {
                $self->{variables}->set($owner, $path, $right);
                return;
            }
            my $left = ($self->{variables}->has($owner, $path) ? (($self->{variables}->get($owner, $path)) // java::lang::Object::jnpe()) : 0);
            for my $switch_value ($op) {
                my $switch_start = 4;
                    $switch_start = 0 if $switch_value eq "+";
                    $switch_start = 1 if $switch_value eq "-";
                    $switch_start = 2 if $switch_value eq "*";
                    $switch_start = 3 if $switch_value eq "/";
                if ($switch_start <= 0) {
                    $self->{variables}->set($owner, $path, $left + $right);
                    last;
                }
                if ($switch_start <= 1) {
                    $self->{variables}->set($owner, $path, $left - $right);
                    last;
                }
                if ($switch_start <= 2) {
                    $self->{variables}->set($owner, $path, $left * $right);
                    last;
                }
                if ($switch_start <= 3) {
                    $self->{variables}->set($owner, $path, do { my $jl = $left; my $jr = $right; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                    last;
                }
                if ($switch_start <= 4) {
                    die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Assignment " . ($op // 'null'));
                }
            }
    }

    sub assign {
        my ($invocant, @arguments) = @_;
        return assign_j3($invocant, @arguments) if scalar(@arguments) == 3;
        return assign_j4($invocant, @arguments) if scalar(@arguments) == 4;
        return $invocant->SUPER::assign(@arguments) if __PACKAGE__->can('SUPER::assign');
        die "No method assign takes " . scalar(@arguments) . " arguments";
    }
    

    # throws Exception
    sub firstStep {
        my ($self, $event) = @_;
        return $self->SUPER::firstStep(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::firstStep');
            my $layer = $self->target("Object");
            my $key = $self->propertyPath(("" . (($self->{arguments}->get("Behavior") // 'null'))), "firstStep" . ($event // 'null'));
            if ($self->{variables}->has($layer->{gdObject}, $key)) {
                return 0;
            }
            $self->{variables}->set($layer->{gdObject}, $key, 1);
            return 1;
    }
    

    # throws Exception
    sub timerSeconds {
        my ($self, $params) = @_;
        return $self->SUPER::timerSeconds(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::timerSeconds');
            return $self->{state}->objectSeconds($self->target($params->[0]), $self->text($params->[1]));
    }
    

    # throws Exception
    sub dispatch {
        my ($self, $type, $parameters) = @_;
        return $self->SUPER::dispatch(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::dispatch');
            my $function = $self->{game}->extensionNode((join("__", split(quotemeta("::"), $type, -1)) // 'null') . "GDNode", $self->{registry});
            my $callerSlot = (Scalar::Util::blessed($function) && $function->isa('org::allbinary::game::canvas::GDExtensionExpression')) && java::lang::Object::jsame(index($type, "::"), rindex($type, "::"))
             && scalar(@{$parameters}) > scalar(@{($function)->{names}}) && (Scalar::Util::blessed($self->{arguments}->get($parameters->[0])) && $self->{arguments}->get($parameters->[0])->isa('org::allbinary::game::layer::GDGameLayer'));
            my $start = (scalar(@{$parameters}) > 0 && ($parameters->[0]->isEmpty() || $callerSlot) ? 1 : 0);
            my $args = [(undef) x (((((scalar(@{$parameters}) + 1) & 4294967295) ^ 2147483648) - 2147483648))];
            for (my $i = $start; $i < scalar(@{$parameters}); $i++) {
                my $token = $parameters->[$i];
                my $dot = index($token, ".");
                if ($self->{factories}->containsKey($token)) {
                    $args->[$i - $start + 1] = $self->{factories}->get($token);
                } elsif ($dot > 0 && (Scalar::Util::blessed($self->{arguments}->get((($dot) <= length($token) && ($dot) >= 0 ? substr($token, 0, ($dot)) : java::lang::Object::jsubstring($token, 0, ($dot))))) && $self->{arguments}->get((($dot) <= length($token) && ($dot) >= 0 ? substr($token, 0, ($dot)) : java::lang::Object::jsubstring($token, 0, ($dot))))->isa('java::util::Map'))) {
                    $args->[$i - $start + 1] = $self->{variables}->get($self->{arguments}->get((($dot) <= length($token) && ($dot) >= 0 ? substr($token, 0, ($dot)) : java::lang::Object::jsubstring($token, 0, ($dot)))), (($dot + 1) >= 0 && ($dot + 1) <= length($token) ? substr($token, ($dot + 1)) : java::lang::Object::jsubstring($token, ($dot + 1))));
                } elsif ($self->{arguments}->containsKey($token)) {
                    $args->[$i - $start + 1] = $self->{arguments}->get($token);
                } elsif ((Scalar::Util::blessed($function) && $function->isa('org::allbinary::game::canvas::GDExtensionExpression')) && ($function)->numericParameter((((($i - $start + 1) & 4294967295) ^ 2147483648) - 2147483648)) && !((length($token) == 0))) {
                    $args->[$i - $start + 1] = $self->number($token);
                } elsif ((index($token, "::") >= 0)) {
                    $args->[$i - $start + 1] = $self->property(join("::", split(quotemeta("::this.gdUtil."), $token, -1)));
                } else {
                    $args->[$i - $start + 1] = $self->text($token);
                }
            }
            if ((Scalar::Util::blessed($function) && $function->isa('org::allbinary::game::canvas::GDExtensionExpression'))) {
                my $action = $function;
                my $getterName = $action->operatorGetter();
                if (!((length($getterName) == 0)) && scalar(@{$args}) > 2 && scalar(@{$parameters}) >= (((($start + 2) & 4294967295) ^ 2147483648) - 2147483648)) {
                    my $operator = $parameters->[$start];
                    my $operand = $self->number($parameters->[$start + 1]);
                    my $target = ((((scalar(@{$action->{names}}) - 1) & 4294967295) ^ 2147483648) - 2147483648);
                    java::lang::System::arraycopy($args, 3, $args, 1, (((($target - 1) & 4294967295) ^ 2147483648) - 2147483648));
                    my $value = $operand;
                    if (!(("=" eq ($operator // "\x{110000}")))) {
                        my $getter = $self->{game}->extensionNode($getterName, $self->{registry});
                        $getter->processExtensionParams($args, [(0) x (scalar(@{$args}))], [(0) x (scalar(@{$args}))], [(0.0) x (scalar(@{$args}))]);
                        my $previous = (($getter->getReturnValue()) // java::lang::Object::jnpe());
                        for my $switch_value ($operator) {
                            my $switch_start = 4;
                                $switch_start = 0 if $switch_value eq "+";
                                $switch_start = 1 if $switch_value eq "-";
                                $switch_start = 2 if $switch_value eq "*";
                                $switch_start = 3 if $switch_value eq "/";
                            if ($switch_start <= 0) {
                                $value = $previous + $operand;
                                last;
                            }
                            if ($switch_start <= 1) {
                                $value = $previous - $operand;
                                last;
                            }
                            if ($switch_start <= 2) {
                                $value = $previous * $operand;
                                last;
                            }
                            if ($switch_start <= 3) {
                                $value = do { my $jl = $previous; my $jr = $operand; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                                last;
                            }
                            if ($switch_start <= 4) {
                                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Unsupported operator " . ($operator // 'null'));
                            }
                        }
                    }
                    $args->[$target] = $value;
                }
            }
            $function->processExtensionParams($args, [(0) x (scalar(@{$args}))], [(0) x (scalar(@{$args}))], [(0.0) x (scalar(@{$args}))]);
            return $function->getReturnValue();
    }
    

    # throws Exception
    sub condition {
        my ($self, $type, $inverted, $parameters) = @_;
        return $self->SUPER::condition(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::condition');
            if ($self->{receiverDeleted}) {
                return 0;
            }
            if ((index($type, "PlayingCard::PlayingCard::Check") == 0)) {
                return $inverted != $self->checkCard($self->target($parameters->[0]), $type, ("" . (($self->{arguments}->getOrDefault($parameters->[1], $parameters->[1]) // 'null'))), $parameters->[2]);
            }
            if (("GlobalVolume" eq ($type // "\x{110000}"))) {
                return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($self->{game}->masterVolume(), do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
            }
            if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" eq ($type // "\x{110000}")) || ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" eq ($type // "\x{110000}"))) {
                return $inverted != $self->{state}->justSwitched($self->target($parameters->[0]), (substr($type, -length("BeenChecked")) eq "BeenChecked"));
            }
            if (("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" eq ($type // "\x{110000}"))) {
                my $button = $self->target($parameters->[0]);
                return $inverted != ($button->isVisible() && $self->{state}->hovered($button, $self->{util}->MouseX(), $self->{util}->MouseY()));
            }
            if (("ObjectTimer" eq ($type // "\x{110000}"))) {
                return $inverted != ($self->timerSeconds($parameters) > $self->number($parameters->[2]));
            }
            if (("CompareObjectTimer" eq ($type // "\x{110000}"))) {
                return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($self->timerSeconds($parameters), do { my $jc = $parameters->[2]; $jc }, $self->number($parameters->[3]));
            }
            my ($layer, $path, $current, $numericText, $number, $argument, $dx, $dy, $flag, $position); for my $switch_value ($type) {
                my $switch_start = 29;
                    $switch_start = 0 if $switch_value eq "VarGlobal";
                    $switch_start = 1 if $switch_value eq "NumberVariable";
                    $switch_start = 1 if $switch_value eq "BuiltinCommonInstructions::CompareNumbers";
                    $switch_start = 2 if $switch_value eq "BehaviorActivated";
                    $switch_start = 3 if $switch_value eq "Speed";
                    $switch_start = 3 if $switch_value eq "Vitesse";
                    $switch_start = 4 if $switch_value eq "MouseButtonPressed";
                    $switch_start = 5 if $switch_value eq "IsCursorOnObject";
                    $switch_start = 6 if $switch_value eq "CompareObjectText";
                    $switch_start = 6 if $switch_value eq "TextObject::String";
                    $switch_start = 7 if $switch_value eq "VarObjet";
                    $switch_start = 8 if $switch_value eq "VariableChildExists2";
                    $switch_start = 9 if $switch_value eq "BooleanVariable";
                    $switch_start = 10 if $switch_value eq "StringVariable";
                    $switch_start = 11 if $switch_value eq "CompareArgumentAsString";
                    $switch_start = 12 if $switch_value eq "TiledSpriteObject::Opacity";
                    $switch_start = 13 if $switch_value eq "SceneVariableAsBoolean";
                    $switch_start = 14 if $switch_value eq "DepartScene";
                    $switch_start = 15 if $switch_value eq "KeyFromTextPressed";
                    $switch_start = 16 if $switch_value eq "KeyFromTextReleased";
                    $switch_start = 17 if $switch_value eq "CollisionNP";
                    $switch_start = 18 if $switch_value eq "FlippableCapability::FlippableBehavior::FlippedY";
                    $switch_start = 18 if $switch_value eq "FlippedY";
                    $switch_start = 19 if $switch_value eq "FlippableCapability::FlippableBehavior::FlippedX";
                    $switch_start = 19 if $switch_value eq "FlippedX";
                    $switch_start = 20 if $switch_value eq "Distance";
                    $switch_start = 21 if $switch_value eq "ObjectVariableAsBoolean";
                    $switch_start = 22 if $switch_value eq "PosX";
                    $switch_start = 22 if $switch_value eq "PosY";
                    $switch_start = 23 if $switch_value eq "BoundingBoxCenterX";
                    $switch_start = 23 if $switch_value eq "BoundingBoxLeft";
                    $switch_start = 23 if $switch_value eq "BoundingBoxRight";
                    $switch_start = 23 if $switch_value eq "BoundingBoxCenterY";
                    $switch_start = 23 if $switch_value eq "BoundingBoxTop";
                    $switch_start = 23 if $switch_value eq "BoundingBoxBottom";
                    $switch_start = 24 if $switch_value eq "PickedInstancesCount";
                    $switch_start = 25 if $switch_value eq "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle";
                    $switch_start = 26 if $switch_value eq "PlatformBehavior::CanJump";
                    $switch_start = 27 if $switch_value eq "PlatformBehavior::IsJumping";
                    $switch_start = 28 if $switch_value eq "GetArgumentAsBoolean";
                if ($switch_start <= 0) {
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($self->numericVariable(do { my $jc = $self->{game}; $jc }, $self->indexedPath($parameters->[0])), do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
                }
                if ($switch_start <= 1) {
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($self->number($parameters->[0]), do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
                }
                if ($switch_start <= 2) {
                    return $inverted != $self->{state}->enabled($self->target($parameters->[0]), ("" . (($self->{arguments}->getOrDefault($parameters->[1], $parameters->[1]) // 'null'))));
                }
                if ($switch_start <= 3) {
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($self->{state}->{eventForces}->speed($self->target($parameters->[0])), do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
                }
                if ($switch_start <= 4) {
                    return $inverted != $self->{state}->pointerDown();
                }
                if ($switch_start <= 5) {
                    return $inverted != $self->{state}->hovered($self->target($parameters->[0]), $self->{util}->MouseX(), $self->{util}->MouseY());
                }
                if ($switch_start <= 6) {
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare(($self->target($parameters->[0])->Text() cmp $self->text($parameters->[2])), $parameters->[1], 0);
                }
                if ($switch_start <= 7) {
                    $layer = $self->target($parameters->[0]);
                    $path = $self->indexedPath($parameters->[1]);
                    $current = ($self->{variables}->has($layer->{gdObject}, $path) ? $self->{variables}->get($layer->{gdObject}, $path) : 0);
                    $numericText = (("" . (($current // 'null'))) =~ s/^\s+|\s+$//gr);
                    $number = ((length($numericText) == 0) ? 0 : ($numericText + 0));
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($number, do { my $jc = $parameters->[2]; $jc }, $self->number($parameters->[3]));
                }
                if ($switch_start <= 8) {
                    if ($self->{arguments}->containsKey($parameters->[0])) {
                        return $inverted != $self->{variables}->has($self->{arguments}->get($parameters->[0]), $self->text($parameters->[1]));
                    }
                    last;
                }
                if ($switch_start <= 9) {
                    if ($parameters->[0]->contains("[")) {
                        return $inverted != (java::lang::Object::jequals(1, $self->{variables}->get(do { my $jc = $self->{scene}; $jc }, $self->indexedPath($parameters->[0]))) == $self->truth($parameters->[1]));
                    }
                    if ($self->{arguments}->containsKey($parameters->[0])) {
                        return $inverted != ($self->truth(("" . (($self->{arguments}->get($parameters->[0]) // 'null')))) == $self->truth($parameters->[1]));
                    }
                    if ($self->hasBehaviorField($parameters->[0])) {
                        return $inverted != (java::lang::Object::jequals(1, $self->behaviorField($parameters->[0])) == $self->truth($parameters->[1]));
                    }
                    last;
                }
                if ($switch_start <= 10) {
                    if ($self->{arguments}->containsKey($parameters->[0]) || $self->hasBehaviorField($parameters->[0])) {
                        my $source = ($self->{arguments}->containsKey($parameters->[0]) ? $self->{arguments}->get($parameters->[0]) : $self->behaviorField($parameters->[0]));
                        return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare((("" . (($source // 'null'))) cmp $self->text($parameters->[2])), $parameters->[1], 0);
                    }
                    last;
                }
                if ($switch_start <= 11) {
                    $argument = ("" . (($self->{arguments}->getOrDefault($self->text($parameters->[0]), "") // 'null')));
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare(($argument cmp $self->text($parameters->[2])), $parameters->[1], 0);
                }
                if ($switch_start <= 12) {
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare((0 + $self->target($parameters->[0])->{gdObject}->{opacity}), do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
                }
                if ($switch_start <= 13) {
                    return $inverted != (java::lang::Object::jequals(1, $self->{variables}->get($self->{scene}, $parameters->[0])) == $self->truth($parameters->[1]));
                }
                if ($switch_start <= 14) {
                    return $inverted != $self->{state}->{sceneStarted};
                }
                if ($switch_start <= 15) {
                    return $inverted != $self->{state}->held($self->text($parameters->[1]));
                }
                if ($switch_start <= 16) {
                    return $inverted != $self->{state}->justReleased($self->text($parameters->[1]));
                }
                if ($switch_start <= 17) {
                    return $inverted != $self->collides($parameters->[0], $parameters->[1]);
                }
                if ($switch_start <= 18) {
                    return $inverted != ($self->target($parameters->[0])->{gdObject}->{scaleY} < 0.0);
                }
                if ($switch_start <= 19) {
                    return $inverted != ($self->target($parameters->[0])->{gdObject}->{scaleX} < 0.0);
                }
                if ($switch_start <= 20) {
                    $dx = $self->number(($parameters->[0] // 'null') . ".CenterX()") - $self->number(($parameters->[1] // 'null') . ".CenterX()");
                    $dy = $self->number(($parameters->[0] // 'null') . ".CenterY()") - $self->number(($parameters->[1] // 'null') . ".CenterY()");
                    return $inverted != ('Math'->hypot($dx, $dy) <= $self->number($parameters->[2]));
                }
                if ($switch_start <= 21) {
                    $flag = $self->{variables}->get($self->target($parameters->[0])->{gdObject}, $parameters->[1]);
                    return $inverted != (java::lang::Object::jequals(1, $flag) == $self->truth($parameters->[2]));
                }
                if ($switch_start <= 22) {
                    $position = $self->number(($parameters->[0] // 'null') . "." . ((3 <= length($type) ? substr($type, 3) : java::lang::Object::jsubstring($type, 3)) // 'null') . "()");
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($position, do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
                }
                if ($switch_start <= 23) {
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare('org::allbinary::game::canvas::GDInstructionOperands'->property($self->target($parameters->[0])->{gdObject}, $type), do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
                }
                if ($switch_start <= 24) {
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($self->layers($parameters->[0])->size(), do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
                }
                if ($switch_start <= 25) {
                    return $inverted != $self->{scene}->{instructions}->{platforms}->moving($self->target($parameters->[0]));
                }
                if ($switch_start <= 26) {
                    return $inverted != $self->{state}->{platforms}->canJump($self->target($parameters->[0]));
                }
                if ($switch_start <= 27) {
                    return $inverted != $self->{state}->{platforms}->jumping($self->target($parameters->[0]));
                }
                if ($switch_start <= 28) {
                    return $inverted != $self->truth(("" . (($self->{arguments}->get('org::allbinary::game::canvas::GDInstructionOperands'->unquote($parameters->[0])) // 'null'))));
                }
                if ($switch_start <= 29) {
                    last;
                }
            }
            if (($type eq "LayerVisible")) {
                my $layer = $self->target("Object");
                return $inverted != ($layer->isVisible() && ($layer->{gdObject}->{gdLayerName} eq ($self->text($parameters->[1]) // "\x{110000}")));
            }
            if (($type eq "Visible")) {
                return $inverted != $self->target($parameters->[0])->isVisible();
            }
            if (($type eq "SourisX") || ($type eq "SourisY")) {
                my $layer = $self->text($parameters->[3]);
                my $coordinate = (($type eq "SourisX") ? (((($self->{util}->MouseX() + $self->{state}->cameraLeft($layer)) & 4294967295) ^ 2147483648) - 2147483648) : (((($self->{util}->MouseY() + $self->{state}->cameraTop($layer)) & 4294967295) ^ 2147483648) - 2147483648));
                return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($coordinate, do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
            }
            if (($type eq "SourisBouton")) {
                return $inverted != $self->{state}->{touchStarted};
            }
            if (($type eq "Egal")) {
                return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($self->number($parameters->[0]), do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
            }
            my $property = rindex($type, "::Property");
            if ($property > 0) {
                my $name = $self->propertyPath(("" . (($self->{arguments}->get($parameters->[1]) // 'null'))), (($property + 10) >= 0 && ($property + 10) <= length($type) ? substr($type, ($property + 10)) : java::lang::Object::jsubstring($type, ($property + 10))));
                my $value = $self->{variables}->get($self->target($parameters->[0])->{gdObject}, $name);
                if (scalar(@{$parameters}) == 2) {
                    return $inverted != java::lang::Object::jequals(1, $value);
                }
                if ((defined($value) && !ref($value))) {
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare((($value) cmp $self->text($parameters->[3])), $parameters->[2], 0);
                }
                return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare((($value) // java::lang::Object::jnpe()), do { my $jc = $parameters->[2]; $jc }, $self->number($parameters->[3]));
            }
            if ((index($type, ($self->{extension} // 'null') . "::") == 0)) {
                return $inverted != java::lang::Object::jequals(1, $self->dispatch($type, $parameters));
            }
            if (("VarScene" eq ($type // "\x{110000}"))) {
                if ($parameters->[0]->endsWith("]")) {
                    return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($self->number($parameters->[0]), do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
                }
                my $path = $self->indexedPath($parameters->[0]);
                my $left = ($self->{variables}->has($self->{scene}, $path) ? $self->{variables}->get($self->{scene}, $path) : 0);
                return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare((($left) // java::lang::Object::jnpe()), do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
            }
            if (("Angle" eq ($type // "\x{110000}"))) {
                my $layer = $self->{arguments}->get($parameters->[0]);
                return $inverted != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($layer->{gdObject}->Angle(), do { my $jc = $parameters->[1]; $jc }, $self->number($parameters->[2]));
            }
            my $instruction = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->new($self->{scene}, $self->{game}, [(undef) x (0)], $type, $inverted, $parameters);
            $instruction->{arguments}->putAll($self->{arguments});
            return $instruction->execute();
    }
    

    sub truth {
        my ($self, $value) = @_;
        return $self->SUPER::truth(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::truth');
            return (lc("true") eq lc($value)) || (lc("yes") eq lc($value)) || ("1" eq ($value // "\x{110000}"));
    }
    

    sub overlap {
        my ($self, $a, $b) = @_;
        return $self->SUPER::overlap(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::overlap');
            return !java::lang::Object::jsame($a, $b)
             && $a->{gdObject}->X() < $b->{gdObject}->X2() && $a->{gdObject}->X2() > $b->{gdObject}->X() && $a->{gdObject}->Y() < $b->{gdObject}->Y2() && $a->{gdObject}->Y2() > $b->{gdObject}->Y();
    }
    

    sub collides {
        my ($self, $first, $second) = @_;
        return $self->SUPER::collides(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::collides');
            if (!($self->{arguments}->containsKey($first))) {
                return 0;
            }
            my $a = $self->target($first);
            for my $b (@{java::lang::Object::jforeach($self->layers($second))}) {
                if ($self->overlap($a, $b)) {
                    return 1;
                }
            }
            return 0;
    }
    

    sub separate {
        my ($self, $a, $b) = @_;
        return $self->SUPER::separate(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::separate');
            if (!($self->overlap($a, $b))) {
                return;
            }
            my $left = (((($b->{gdObject}->X() - $a->{gdObject}->X2()) & 4294967295) ^ 2147483648) - 2147483648);
            my $right = (((($b->{gdObject}->X2() - $a->{gdObject}->X()) & 4294967295) ^ 2147483648) - 2147483648);
            my $top = (((($b->{gdObject}->Y() - $a->{gdObject}->Y2()) & 4294967295) ^ 2147483648) - 2147483648);
            my $bottom = (((($b->{gdObject}->Y2() - $a->{gdObject}->Y()) & 4294967295) ^ 2147483648) - 2147483648);
            my $dx = (((((abs($left)) & 4294967295) ^ 2147483648) - 2147483648) < ((((abs($right)) & 4294967295) ^ 2147483648) - 2147483648) ? $left : $right);
            my $dy = (((((abs($top)) & 4294967295) ^ 2147483648) - 2147483648) < ((((abs($bottom)) & 4294967295) ^ 2147483648) - 2147483648) ? $top : $bottom);
            my $horizontal = ((((abs($dx)) & 4294967295) ^ 2147483648) - 2147483648) < ((((abs($dy)) & 4294967295) ^ 2147483648) - 2147483648);
            $a->setPosition((((($a->{gdObject}->X() + (($horizontal ? $dx : 0))) & 4294967295) ^ 2147483648) - 2147483648), (((($a->{gdObject}->Y() + (($horizontal ? 0 : $dy))) & 4294967295) ^ 2147483648) - 2147483648), $a->getZP());
            $a->updateGDObject(0);
    }
    

    sub target {
        my ($self, $name) = @_;
        return $self->SUPER::target(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::target');
            my $value = $self->{arguments}->get($name);
            if (!(((Scalar::Util::blessed($value) && $value->isa('org::allbinary::game::layer::GDGameLayer'))))) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Missing object " . ($name // 'null'));
            }
            return $value;
    }
    

    sub propertyPath {
        my ($self, $behavior, $property) = @_;
        return $self->SUPER::propertyPath(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::propertyPath');
            return "__behavior." . ($behavior // 'null') . "." . ($property // 'null');
    }
    

    # throws Exception
    sub defaultValue {
        my ($self, $key, $type, $value) = @_;
        return $self->SUPER::defaultValue(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::defaultValue');
            my $path = $self->propertyPath(("" . (($self->{arguments}->get("Behavior") // 'null'))), $key);
            my $owner = $self->target("Object");
            if (!($self->{variables}->has($owner->{gdObject}, $path))) {
                my $initial = undef;
                if (($type eq "Number")) {
                    $initial = ((length($value) == 0) ? 0.0 : (join(".", split(quotemeta(","), $value, -1)) + 0));
                } elsif (($type eq "Boolean")) {
                    $initial = ("" . (($value ? "true" : "false")));
                } else {
                    $initial = $value;
                }
                $self->{variables}->set($owner->{gdObject}, $path, $initial);
            }
    }
    

    sub fieldPath {
        my ($self, $key) = @_;
        return $self->SUPER::fieldPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::fieldPath');
            return $self->propertyPath(("" . (($self->{arguments}->get("Behavior") // 'null'))), $key);
    }
    

    # throws Exception
    sub hasBehaviorField {
        my ($self, $key) = @_;
        return $self->SUPER::hasBehaviorField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::hasBehaviorField');
            return $self->{arguments}->containsKey("Behavior") && (Scalar::Util::blessed($self->{arguments}->get("Object")) && $self->{arguments}->get("Object")->isa('org::allbinary::game::layer::GDGameLayer')) && $self->{variables}->has(do { my $jc = $self->target("Object")->{gdObject}; $jc }, $self->fieldPath($key));
    }
    

    # throws Exception
    sub behaviorField {
        my ($self, $key) = @_;
        return $self->SUPER::behaviorField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::behaviorField');
            return $self->{variables}->get(do { my $jc = $self->target("Object")->{gdObject}; $jc }, $self->fieldPath($key));
    }
    

    # throws Exception
    sub text {
        my ($self, $value) = @_;
        return $self->SUPER::text(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::text');
            my $expression = ($value =~ s/^\s+|\s+$//gr);
            if (!($self->{arguments}->containsKey($expression)) && $self->hasBehaviorField($expression)) {
                my $field = $self->behaviorField($expression);
                if ((defined($field) && !ref($field))) {
                    return $field;
                }
            }
            my $dot = index($expression, ".");
            my $separator = index($expression, "::");
            if ($dot > 0 && $separator > $dot && (substr($expression, -length("()")) eq "()") && index($expression, "(") == ((((length($expression) - 2) & 4294967295) ^ 2147483648) - 2147483648) && (Scalar::Util::blessed($self->{arguments}->get((($dot) <= length($expression) && ($dot) >= 0 ? substr($expression, 0, ($dot)) : java::lang::Object::jsubstring($expression, 0, ($dot))))) && $self->{arguments}->get((($dot) <= length($expression) && ($dot) >= 0 ? substr($expression, 0, ($dot)) : java::lang::Object::jsubstring($expression, 0, ($dot))))->isa('org::allbinary::game::layer::GDGameLayer')) && index($expression, " ") < 0 && index($expression, "+") < 0) {
                return ("" . (($self->property(join("::", split(quotemeta("::this.gdUtil."), $expression, -1))) // 'null')));
            }
            return $self->SUPER::text($value);
    }
    

    # throws Exception
    sub property {
        my ($self, $expression) = @_;
        return $self->SUPER::property(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::property');
            my $dot = index($expression, ".");
            my $marker = index($expression, "::");
            my $name = (($dot + 1) >= 0 && ($marker) <= length($expression) && ($dot + 1) <= ($marker) ? substr($expression, ($dot + 1), ($marker) - ($dot + 1)) : java::lang::Object::jsubstring($expression, ($dot + 1), ($marker)));
            my $behavior = ("" . (($self->{arguments}->getOrDefault($name, $name) // 'null')));
            my $owner = $self->target((($dot) <= length($expression) && ($dot) >= 0 ? substr($expression, 0, ($dot)) : java::lang::Object::jsubstring($expression, 0, ($dot))));
            my $member = (($marker + 2) >= 0 && (length($expression) - 2) <= length($expression) && ($marker + 2) <= (length($expression) - 2) ? substr($expression, ($marker + 2), (length($expression) - 2) - ($marker + 2)) : java::lang::Object::jsubstring($expression, ($marker + 2), (length($expression) - 2)));
            if (("PlayingCard" eq $behavior) || (("Behavior" eq $name) && ("PlayingCard" eq ($self->{behaviorType} // "\x{110000}")))) {
                if (("Value" eq $member) || ("SuiteId" eq $member) || ("Id" eq $member)) {
                    return 'org::allbinary::game::canvas::GDInstructionOperands'->cardNumber($self->cardId($owner, $behavior), $member);
                }
            }
            if (($member eq "MaxSpeed")) {
                return $self->{state}->{platforms}->maximumSpeed($owner);
            }
            if ((index($member, "Property") == 0)) {
                return $self->{variables}->get(do { my $jc = $owner->{gdObject}; $jc }, $self->propertyPath($behavior, (8 <= length($member) ? substr($member, 8) : java::lang::Object::jsubstring($member, 8))));
            }
            my $type = (("Behavior" eq $name) && !((length($self->{behaviorType}) == 0)) ? $self->{behaviorType} : $behavior);
            my $node = $self->{game}->extensionNode(($self->{extension} // 'null') . "__" . ($type // 'null') . "__" . ($member // 'null') . "GDNode", $self->{registry});
            $node->processExtensionParams([$self, $owner, $behavior], [(0) x (3)], [(0) x (3)], [(0.0) x (3)]);
            return $node->getReturnValue();
    }
    

    # throws Exception
    sub number {
        my ($self, $source) = @_;
        return $self->SUPER::number(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::number');
            my $expression = join("", split(quotemeta("this.gdUtil."), join("::", split(quotemeta("::this.gdUtil."), ($source =~ s/^\s+|\s+$//gr), -1)), -1));
            if ((index($expression, "PlayingCard::") == 0)) {
                return $self->SUPER::number($expression);
            }
            if ($self->hasBehaviorField($expression) && (Scalar::Util::blessed($self->behaviorField($expression)) && $self->behaviorField($expression)->isa('org::allbinary::game::canvas::Number'))) {
                return (($self->behaviorField($expression)) // java::lang::Object::jnpe());
            }
            if ((index($expression, "Inventories[") == 0)) {
                return $self->SUPER::number($self->structurePath($expression));
            }
            if ((index($expression, "round(") == 0) && (substr($expression, -length(")")) eq ")")) {
                return java::lang::Object::jround_long($self->number(((length($expression) - 1) <= length($expression) && 6 <= (length($expression) - 1) ? substr($expression, 6, (length($expression) - 1) - 6) : java::lang::Object::jsubstring($expression, 6, (length($expression) - 1)))));
            }
            if ((index($expression, "RandomFloatInRange(") == 0) && (substr($expression, -length(")")) eq ")")) {
                my $args = ((length($expression) - 1) <= length($expression) && 19 <= (length($expression) - 1) ? substr($expression, 19, (length($expression) - 1) - 19) : java::lang::Object::jsubstring($expression, 19, (length($expression) - 1)));
                my $split = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($args, ",");
                return $self->{util}->RandomFloatInRange($self->number((($split) <= length($args) && ($split) >= 0 ? substr($args, 0, ($split)) : java::lang::Object::jsubstring($args, 0, ($split)))), $self->number((($split + 1) >= 0 && ($split + 1) <= length($args) ? substr($args, ($split + 1)) : java::lang::Object::jsubstring($args, ($split + 1)))));
            }
            if ((index($expression, "max(") == 0) && (substr($expression, -length(")")) eq ")")) {
                my $args = ((length($expression) - 1) <= length($expression) && 4 <= (length($expression) - 1) ? substr($expression, 4, (length($expression) - 1) - 4) : java::lang::Object::jsubstring($expression, 4, (length($expression) - 1)));
                my $split = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($args, ",");
                return java::lang::Object::jfmax($self->number((($split) <= length($args) && ($split) >= 0 ? substr($args, 0, ($split)) : java::lang::Object::jsubstring($args, 0, ($split)))), $self->number((($split + 1) >= 0 && ($split + 1) <= length($args) ? substr($args, ($split + 1)) : java::lang::Object::jsubstring($args, ($split + 1)))));
            }
            my $dot = index($expression, ".");
            if ($dot > 0 && index($expression, "::") > $dot && (Scalar::Util::blessed($self->{arguments}->get((($dot) <= length($expression) && ($dot) >= 0 ? substr($expression, 0, ($dot)) : java::lang::Object::jsubstring($expression, 0, ($dot))))) && $self->{arguments}->get((($dot) <= length($expression) && ($dot) >= 0 ? substr($expression, 0, ($dot)) : java::lang::Object::jsubstring($expression, 0, ($dot))))->isa('org::allbinary::game::layer::GDGameLayer')) && (substr($expression, -length("()")) eq "()") && index($expression, "(") == ((((length($expression) - 2) & 4294967295) ^ 2147483648) - 2147483648) && index($expression, "*") < 0 && index($expression, "/") < 0 && index($expression, "+") < 0 && index($expression, "-") < 0) {
                return (($self->property($expression)) // java::lang::Object::jnpe());
            }
            return $self->SUPER::number($expression);
    }
    

    sub paintColor {
        my ($self, $drawing, $color, $alpha) = @_;
        return $self->SUPER::paintColor(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDPrimitiveDrawing'))) && __PACKAGE__->can('SUPER::paintColor');
            my $first = index($color, ";");
            my $last = rindex($color, ";");
            my $rgb = java::lang::Object::jparse_int((($first) <= length($color) && ($first) >= 0 ? substr($color, 0, ($first)) : java::lang::Object::jsubstring($color, 0, ($first)))) * 65536 + java::lang::Object::jparse_int((($first + 1) >= 0 && ($last) <= length($color) && ($first + 1) <= ($last) ? substr($color, ($first + 1), ($last) - ($first + 1)) : java::lang::Object::jsubstring($color, ($first + 1), ($last)))) * 256 + java::lang::Object::jparse_int((($last + 1) >= 0 && ($last + 1) <= length($color) ? substr($color, ($last + 1)) : java::lang::Object::jsubstring($color, ($last + 1))));
            $drawing->addFillColor(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->createInstanceA((((($alpha << 24) & 4294967295) ^ 2147483648) - 2147483648), $rgb));
    }
    

    # throws Exception
    sub draw {
        my ($self, $kind, $args) = @_;
        return $self->SUPER::draw(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::draw');
            my $drawing = $self->target($args->[0])->{primitiveDrawing};
            my ($x, $y, $right, $bottom, $border, $cx, $cy, $radius); for my $switch_value ($kind) {
                my $switch_start = 7;
                    $switch_start = 0 if $switch_value eq "FillOpacity";
                    $switch_start = 1 if $switch_value eq "OutlineOpacity";
                    $switch_start = 2 if $switch_value eq "OutlineSize";
                    $switch_start = 3 if $switch_value eq "FillColor";
                    $switch_start = 4 if $switch_value eq "OutlineColor";
                    $switch_start = 5 if $switch_value eq "Rectangle";
                    $switch_start = 6 if $switch_value eq "Circle";
                if ($switch_start <= 0) {
                    $self->{opacity} = java::lang::Object::jd2i($self->number($args->[2]));
                    return;
                }
                if ($switch_start <= 1) {
                    $self->{outlineOpacity} = java::lang::Object::jd2i($self->number($args->[2]));
                    return;
                }
                if ($switch_start <= 2) {
                    $self->{outlineWidth} = java::lang::Object::jd2i($self->number($args->[2]));
                    return;
                }
                if ($switch_start <= 3) {
                    $self->{fillColor} = $self->color($args->[1]);
                    return;
                }
                if ($switch_start <= 4) {
                    $self->{outlineColor} = $self->color($args->[1]);
                    return;
                }
                if ($switch_start <= 5) {
                    $x = java::lang::Object::jd2i($self->number($args->[1]));
                    $y = java::lang::Object::jd2i($self->number($args->[2]));
                    $right = java::lang::Object::jd2i($self->number($args->[3]));
                    $bottom = java::lang::Object::jd2i($self->number($args->[4]));
                    $border = $self->{outlineWidth};
                    if ($border > 0) {
                        $self->paintColor($drawing, $self->{outlineColor}, $self->{outlineOpacity});
                        $drawing->addFillRectangle($x, $y, $right, $bottom);
                    }
                    $self->paintColor($drawing, $self->{fillColor}, $self->{opacity});
                    $drawing->addFillRectangle((((($x + $border) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $border) & 4294967295) ^ 2147483648) - 2147483648), (((($right - $border) & 4294967295) ^ 2147483648) - 2147483648), (((($bottom - $border) & 4294967295) ^ 2147483648) - 2147483648));
                    return;
                }
                if ($switch_start <= 6) {
                    $cx = java::lang::Object::jd2i($self->number($args->[1]));
                    $cy = java::lang::Object::jd2i($self->number($args->[2]));
                    $radius = java::lang::Object::jd2i($self->number($args->[3]));
                    $self->paintColor($drawing, $self->{fillColor}, $self->{opacity});
                    for (my $row = ((((-($radius)) & 4294967295) ^ 2147483648) - 2147483648); $row <= $radius; $row++) {
                        my $chord = java::lang::Object::jd2i(sqrt($radius * $radius - $row * $row));
                        $drawing->addFillRectangle((((($cx - $chord) & 4294967295) ^ 2147483648) - 2147483648), (((($cy + $row) & 4294967295) ^ 2147483648) - 2147483648), (((($cx + $chord + 1) & 4294967295) ^ 2147483648) - 2147483648), (((($cy + $row + 1) & 4294967295) ^ 2147483648) - 2147483648));
                    }
                    return;
                }
                if ($switch_start <= 7) {
                    die java::lang::Throwable::jnew('java::lang::UnsupportedOperationException', "Primitive drawing " . ($kind // 'null'));
                }
            }
    }
    

    # throws Exception
    sub color {
        my ($self, $arg) = @_;
        return $self->SUPER::color(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::color');
            return ((index($arg, "::") >= 0) ? ("" . (($self->property(join("::", split(quotemeta("::this.gdUtil."), $arg, -1))) // 'null'))) : $self->text($arg));
    }
    

    # throws Exception
    sub action {
        my ($self, $type, $inverted, $parameters) = @_;
        return $self->SUPER::action(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::action');
            if ($self->{receiverDeleted}) {
                return;
            }
            my ($outline, $shadow, $label, $content, $eventAction, $actionArgs, $action, $turning, $difference, $speedLimit, $maxTurn, $rotated, $aimed, $dx, $dy, $direction, $operation, $copyOut, $operands, $instruction, $effect, $name, $created, $target, $size, $ownerLayer, $fieldName, $prefix); for my $switch_value ($type) {
                my $switch_start = 42;
                    $switch_start = 0 if $switch_value eq "PlayingCard::PlayingCard::SetCardId";
                    $switch_start = 1 if $switch_value eq "Tween::TweenBehavior::AddObjectWidthTween2";
                    $switch_start = 1 if $switch_value eq "Tween::TweenBehavior::AddObjectHeightTween2";
                    $switch_start = 2 if $switch_value eq "TextObject::ChangeColor";
                    $switch_start = 3 if $switch_value eq "TextObject::ShowShadow";
                    $switch_start = 4 if $switch_value eq "TextObject::SetOutline";
                    $switch_start = 5 if $switch_value eq "TextObject::SetShadow";
                    $switch_start = 6 if $switch_value eq "TextObject::Text::SetFontSize";
                    $switch_start = 7 if $switch_value eq "TextObject::String";
                    $switch_start = 8 if $switch_value eq "TiledSpriteObject::Opacity";
                    $switch_start = 8 if $switch_value eq "SetX";
                    $switch_start = 8 if $switch_value eq "SetY";
                    $switch_start = 9 if $switch_value eq "RotateTowardAngle";
                    $switch_start = 10 if $switch_value eq "SetAngle";
                    $switch_start = 11 if $switch_value eq "AddForceTowardPosition";
                    $switch_start = 11 if $switch_value eq "RotateTowardPosition";
                    $switch_start = 12 if $switch_value eq "AddForceAL";
                    $switch_start = 13 if $switch_value eq "ClearForces";
                    $switch_start = 13 if $switch_value eq "Arreter";
                    $switch_start = 14 if $switch_value eq "SetNumberVariable";
                    $switch_start = 15 if $switch_value eq "SetBooleanVariable";
                    $switch_start = 16 if $switch_value eq "SetStringVariable";
                    $switch_start = 17 if $switch_value eq "SceneVariablePushNumber";
                    $switch_start = 17 if $switch_value eq "SceneVariableRemoveAt";
                    $switch_start = 17 if $switch_value eq "GlobalVariableRemoveAt";
                    $switch_start = 17 if $switch_value eq "GlobalVariablePushString";
                    $switch_start = 17 if $switch_value eq "PushStringToObjectVariable";
                    $switch_start = 17 if $switch_value eq "CopyVariableToArgument";
                    $switch_start = 17 if $switch_value eq "CopyVariableToArgument2";
                    $switch_start = 17 if $switch_value eq "CopyArgumentToVariable";
                    $switch_start = 17 if $switch_value eq "CopyArgumentToVariable2";
                    $switch_start = 17 if $switch_value eq "PlaySound";
                    $switch_start = 18 if $switch_value eq "SetZOrder";
                    $switch_start = 18 if $switch_value eq "VariableRemoveChild";
                    $switch_start = 19 if $switch_value eq "ResetTimer";
                    $switch_start = 20 if $switch_value eq "RemoveTimer";
                    $switch_start = 21 if $switch_value eq "ModVarGlobal";
                    $switch_start = 22 if $switch_value eq "ModVarGlobalTxt";
                    $switch_start = 23 if $switch_value eq "SetGlobalVariableAsBoolean";
                    $switch_start = 24 if $switch_value eq "ResetObjectTimer";
                    $switch_start = 25 if $switch_value eq "RemoveObjectTimer";
                    $switch_start = 26 if $switch_value eq "SetReturnBoolean";
                    $switch_start = 27 if $switch_value eq "SetReturnString";
                    $switch_start = 28 if $switch_value eq "EnableEffect";
                    $switch_start = 28 if $switch_value eq "SetEffectStringParameter";
                    $switch_start = 29 if $switch_value eq "SetSceneVariableAsBoolean";
                    $switch_start = 30 if $switch_value eq "Create";
                    $switch_start = 31 if $switch_value eq "ChangeWidth";
                    $switch_start = 31 if $switch_value eq "ChangeHeight";
                    $switch_start = 32 if $switch_value eq "Delete";
                    $switch_start = 33 if $switch_value eq "TopDownMovementBehavior::SimulateLeftKey";
                    $switch_start = 33 if $switch_value eq "TopDownMovementBehavior::SimulateRightKey";
                    $switch_start = 33 if $switch_value eq "TopDownMovementBehavior::SimulateUpKey";
                    $switch_start = 33 if $switch_value eq "TopDownMovementBehavior::SimulateDownKey";
                    $switch_start = 34 if $switch_value eq "PlatformBehavior::SimulateRightKey";
                    $switch_start = 34 if $switch_value eq "PlatformBehavior::SimulateLeftKey";
                    $switch_start = 35 if $switch_value eq "PlatformBehavior::MaxSpeed";
                    $switch_start = 36 if $switch_value eq "PlatformBehavior::IgnoreDefaultControls";
                    $switch_start = 37 if $switch_value eq "PlatformBehavior::ChangePlatformType";
                    $switch_start = 38 if $switch_value eq "SetBooleanObjectVariable";
                    $switch_start = 38 if $switch_value eq "SetObjectVariableAsBoolean";
                    $switch_start = 39 if $switch_value eq "SeparateFromObjects";
                    $switch_start = 40 if $switch_value eq "SetStringObjectVariable";
                    $switch_start = 41 if $switch_value eq "SetNumberObjectVariable";
                    $switch_start = 41 if $switch_value eq "ModVarObjet";
                if ($switch_start <= 0) {
                    $self->setCardId($self->target($parameters->[0]), ("" . (($self->{arguments}->getOrDefault($parameters->[1], $parameters->[1]) // 'null'))), $self->number($parameters->[2]));
                    return;
                }
                if ($switch_start <= 1) {
                    $self->{state}->{tweens}->startSize($self->target($parameters->[0]), $self->text($parameters->[2]), (substr($type, -length("WidthTween2")) eq "WidthTween2"), $self->number($parameters->[3]), $self->text($parameters->[4]), $self->{state}->sceneTime(), java::lang::Object::jd2l((1000.0 * $self->number($parameters->[5]))), $self->truth($parameters->[6]));
                    return;
                }
                if ($switch_start <= 2) {
                    do { my $jo = $self->target($parameters->[0])->textStyle(); $jo->{color} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($self->text($parameters->[1])) };
                    return;
                }
                if ($switch_start <= 3) {
                    do { my $jo = $self->target($parameters->[0])->textStyle(); $jo->{shadow} = ("yes" eq ($parameters->[1] // "\x{110000}")) || (lc($parameters->[1]) eq 'true' ? 1 : 0) };
                    return;
                }
                if ($switch_start <= 4) {
                    $outline = $self->target($parameters->[0])->textStyle();
                    $outline->{outline} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($self->text($parameters->[1]));
                    $outline->{outlineWidth} = java::lang::Object::jd2i($self->number($parameters->[2]));
                    return;
                }
                if ($switch_start <= 5) {
                    $shadow = $self->target($parameters->[0])->textStyle();
                    $shadow->{shadowColor} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($self->text($parameters->[1]));
                    $shadow->{distance} = java::lang::Object::jd2i($self->number($parameters->[3]));
                    $shadow->{direction} = $self->number($parameters->[4]);
                    return;
                }
                if ($switch_start <= 6) {
                    do { my $jo = $self->target($parameters->[0])->textStyle(); $jo->{size} = List::Util::max(1, java::lang::Object::jd2i($self->number($parameters->[2]))) };
                    return;
                }
                if ($switch_start <= 7) {
                    $label = $self->target($parameters->[0]);
                    $content = $self->text($parameters->[2]);
                    $label->setText((("+" eq ($parameters->[1] // "\x{110000}")) ? ($label->Text() // 'null') . ($content // 'null') : $content));
                    return;
                }
                if ($switch_start <= 8) {
                    $eventAction = (($type eq "SetX") ? "MettreX" : (($type eq "SetY") ? "MettreY" : (($type eq "TiledSpriteObject::Opacity") ? "Opacity" : $type)));
                    $actionArgs = 'java::util::Arrays'->copyOf($parameters, scalar(@{$parameters}));
                    if (($type eq "SetX") || ($type eq "SetY")) {
                        $actionArgs->[2] = ("" . (java::lang::Object::jdouble_text($self->number($parameters->[2]))));
                    }
                    $action = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->new($self->{scene}, $self->{game}, [(undef) x (0)], $eventAction, 0, $actionArgs);
                    $action->{arguments}->putAll($self->{arguments});
                    $action->execute();
                    return;
                }
                if ($switch_start <= 9) {
                    $turning = $self->target($parameters->[0]);
                    $difference = 'Math'->IEEEremainder($self->number($parameters->[1]) - $turning->{gdObject}->Angle(), 360.0);
                    $speedLimit = abs($self->number($parameters->[2]));
                    $maxTurn = ($speedLimit == 0.0 ? 180 : $speedLimit * $self->{util}->TimeDelta());
                    $self->{state}->{eventForces}->rotate($turning, java::lang::Object::jfmax(-$maxTurn, java::lang::Object::jfmin($maxTurn, $difference)));
                    return;
                }
                if ($switch_start <= 10) {
                    $rotated = $self->target($parameters->[0]);
                    $rotated->{gdObject}->setAngle(((int(java::lang::Object::jround_long($self->number($parameters->[2]))) + 32768) % 65536 - 32768), $rotated);
                    return;
                }
                if ($switch_start <= 11) {
                    $aimed = $self->target($parameters->[0]);
                    $dx = $self->number($parameters->[1]) - $aimed->{gdObject}->CenterX();
                    $dy = $self->number($parameters->[2]) - $aimed->{gdObject}->CenterY();
                    if ($dx == 0.0 && $dy == 0.0) {
                        return;
                    }
                    $direction = ((atan2($dy, $dx)) * 180 / 3.14159265358979);
                    if (("AddForceTowardPosition" eq ($type // "\x{110000}"))) {
                        $self->{state}->{eventForces}->add($aimed, $direction, $self->number($parameters->[3]));
                    } else {
                        my $current = $aimed->{gdObject}->Angle();
                        my $speed = abs($self->number($parameters->[3]));
                        my $limit = ($speed == 0.0 ? 180 : $speed * $self->{util}->TimeDelta());
                        my $turn = 'Math'->IEEEremainder($direction - $current, 360);
                        $aimed->{gdObject}->setAngle(((int(java::lang::Object::jround_long($current + java::lang::Object::jfmax(-$limit, java::lang::Object::jfmin($limit, $turn)))) + 32768) % 65536 - 32768), $aimed);
                    }
                    return;
                }
                if ($switch_start <= 12) {
                    $self->{state}->{eventForces}->add($self->target($parameters->[0]), $self->number($parameters->[1]), $self->number($parameters->[2]));
                    return;
                }
                if ($switch_start <= 13) {
                    $self->{state}->{eventForces}->stop($self->target($parameters->[0]));
                    return;
                }
                if ($switch_start <= 14) {
                    if ($self->hasBehaviorField($parameters->[0])) {
                        $self->assign(do { my $jc = $self->target("Object")->{gdObject}; $jc }, $self->fieldPath($parameters->[0]), $parameters->[1], $parameters->[2]);
                        return;
                    }
                    $self->assign($parameters->[0], $parameters->[1], $parameters->[2]);
                    return;
                }
                if ($switch_start <= 15) {
                    if ($self->hasBehaviorField($parameters->[0])) {
                        $self->{variables}->set(do { my $jc = $self->target("Object")->{gdObject}; $jc }, $self->fieldPath($parameters->[0]), $self->truth($parameters->[1]));
                        return;
                    }
                    last;
                }
                if ($switch_start <= 16) {
                    if (!($self->hasBehaviorField($parameters->[0])) && ("=" eq ($parameters->[1] // "\x{110000}"))) {
                        $self->{variables}->set(do { my $jc = $self->{scene}; $jc }, $self->indexedPath($parameters->[0]), $self->text($parameters->[2]));
                        return;
                    }
                    if ($self->hasBehaviorField($parameters->[0])) {
                        my $prefix = (("+" eq ($parameters->[1] // "\x{110000}")) ? ("" . (($self->behaviorField($parameters->[0]) // 'null'))) : "");
                        $self->{variables}->set(do { my $jc = $self->target("Object")->{gdObject}; $jc }, $self->fieldPath($parameters->[0]), ($prefix // 'null') . ($self->text($parameters->[2]) // 'null'));
                        return;
                    }
                    last;
                }
                if ($switch_start <= 17) {
                    $self->{game}->playExtensionSound($parameters->[1]);
                    return;
                }
                if ($switch_start <= 18) {
                    $operation = (("CopyArgumentToVariable" eq ($type // "\x{110000}")) ? "CopyArgumentToVariable2" : $type);
                    $copyOut = ($type eq "CopyVariableToArgument") || ($type eq "CopyVariableToArgument2");
                    $operands = ($copyOut ? [$parameters->[0], $self->indexedPath($parameters->[1])] : $parameters);
                    $instruction = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->new($self->{scene}, $self->{game}, [(undef) x (0)], $operation, 0, $operands);
                    $instruction->{arguments}->putAll($self->{arguments});
                    $instruction->execute();
                    return;
                }
                if ($switch_start <= 19) {
                    $self->{state}->resetTimer($self->text($parameters->[1]));
                    return;
                }
                if ($switch_start <= 20) {
                    $self->{state}->removeTimer($self->text($parameters->[1]));
                    return;
                }
                if ($switch_start <= 21) {
                    $self->assign(do { my $jc = $self->{game}; $jc }, $self->indexedPath($parameters->[0]), $parameters->[1], $parameters->[2]);
                    return;
                }
                if ($switch_start <= 22) {
                    {;
                        my $path = $self->indexedPath($parameters->[0]);
                        my $before = (("+" eq ($parameters->[1] // "\x{110000}")) && $self->{variables}->has($self->{game}, $path) ? java::lang::Object::jstring($self->{variables}->get($self->{game}, $path)) : "");
                        $self->{variables}->set(do { my $jc = $self->{game}; $jc }, $path, ($before // 'null') . ($self->text($parameters->[2]) // 'null'));
                        return;
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 23) {
                    $self->{variables}->set(do { my $jc = $self->{game}; $jc }, $self->indexedPath($parameters->[0]), $self->truth($parameters->[1]));
                    return;
                }
                if ($switch_start <= 24) {
                    $self->{state}->resetObjectTimer($self->target($parameters->[0]), $self->text($parameters->[1]));
                    return;
                }
                if ($switch_start <= 25) {
                    $self->{state}->removeObjectTimer($self->target($parameters->[0]), $self->text($parameters->[1]));
                    return;
                }
                if ($switch_start <= 26) {
                    $self->{returned} = $self->truth($parameters->[0]);
                    $self->{hasReturn} = 1;
                    return;
                }
                if ($switch_start <= 27) {
                    $self->{returned} = $self->text($parameters->[0]);
                    $self->{hasReturn} = 1;
                    return;
                }
                if ($switch_start <= 28) {
                    $effect = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->new($self->{scene}, $self->{game}, [(undef) x (0)], $type, 0, $parameters);
                    $effect->{arguments}->putAll($self->{arguments});
                    $effect->execute();
                    return;
                }
                if ($switch_start <= 29) {
                    $self->{variables}->set(do { my $jc = $self->{scene}; $jc }, $self->indexedPath($parameters->[0]), $self->truth($parameters->[1]));
                    return;
                }
                if ($switch_start <= 30) {
                    $name = $parameters->[1];
                    if (!($self->{factories}->containsKey($name))) {
                        die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "No creation binding for " . ($name // 'null'));
                    }
                    $created = $self->{factories}->get($name)->create(do { my $jc = $self->{state}; $jc }, java::lang::Object::jd2i($self->number($parameters->[2])), java::lang::Object::jd2i($self->number($parameters->[3])), $self->text($parameters->[4]));
                    $self->layers($name)->add($created);
                    $self->select($name, $created);
                    return;
                }
                if ($switch_start <= 31) {
                    $target = $self->target($parameters->[0]);
                    $size = java::lang::Object::jd2i($self->number($parameters->[2]));
                    if (!(("=" eq ($parameters->[1] // "\x{110000}")))) {
                        die java::lang::Throwable::jnew('java::lang::UnsupportedOperationException', ($type // 'null') . " " . ($parameters->[1] // 'null'));
                    }
                    $target->{gdObject}->updateSize((($type eq "ChangeWidth") ? $size : $target->{gdObject}->{width}), (($type eq "ChangeHeight") ? $size : $target->{gdObject}->{height}));
                    $target->updateSize();
                    return;
                }
                if ($switch_start <= 32) {
                    for my $anyType (@{java::lang::Object::jforeach($self->layers($parameters->[0]))}) {
                        if (!($anyType->isDestroyed())) {
                            $anyType->setDestroyed(1);
                        }
                    }
                    $self->layers($parameters->[0])->clear();
                    if (("Object" eq ($parameters->[0] // "\x{110000}")) && $self->{arguments}->containsKey("Behavior")) {
                        $self->{receiverDeleted} = 1;
                    }
                    $self->{arguments}->remove($parameters->[0]);
                    return;
                }
                if ($switch_start <= 33) {
                    $self->{state}->{topDown}->control($self->target($parameters->[0]), do { my $js = $type; my $jsb = index($type, "::Simulate") + 10; my $jse = length($type) - 3; $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) });
                    return;
                }
                if ($switch_start <= 34) {
                    $self->{state}->{platforms}->control($self->target($parameters->[0]), ((substr($type, -length("RightKey")) eq "RightKey") ? "Right" : "Left"));
                    return;
                }
                if ($switch_start <= 35) {
                    $self->{state}->{platforms}->setMaximumSpeed($self->target($parameters->[0]), $self->number($parameters->[3]));
                    return;
                }
                if ($switch_start <= 36) {
                    $self->{state}->{platforms}->ignoreControls($self->target($parameters->[0]), $self->truth($parameters->[2]));
                    return;
                }
                if ($switch_start <= 37) {
                    $self->{state}->{platforms}->jumpThrough($self->target($parameters->[0]), ("Jumpthru" eq ($self->text($parameters->[2]) // "\x{110000}")));
                    return;
                }
                if ($switch_start <= 38) {
                    $self->{variables}->set(do { my $jc = $self->target($parameters->[0])->{gdObject}; $jc }, do { my $jc = $parameters->[1]; $jc }, $self->truth($parameters->[2]));
                    return;
                }
                if ($switch_start <= 39) {
                    for my $other (@{java::lang::Object::jforeach($self->layers($parameters->[1]))}) {
                        $self->separate($self->target($parameters->[0]), $other);
                    }
                    return;
                }
                if ($switch_start <= 40) {
                    $ownerLayer = $self->target($parameters->[0]);
                    $fieldName = $self->indexedPath($parameters->[1]);
                    $prefix = (("+" eq ($parameters->[2] // "\x{110000}")) && $self->{variables}->has($ownerLayer->{gdObject}, $fieldName) ? ("" . (($self->{variables}->get($ownerLayer->{gdObject}, $fieldName) // 'null'))) : "");
                    $self->{variables}->set(do { my $jc = $ownerLayer->{gdObject}; $jc }, $fieldName, ($prefix // 'null') . ($self->text($parameters->[3]) // 'null'));
                    return;
                }
                if ($switch_start <= 41) {
                    $self->assign($self->target($parameters->[0])->{gdObject}, $parameters->[1], $parameters->[2], $parameters->[3]);
                    return;
                }
                if ($switch_start <= 42) {
                    last;
                }
            }
            if ((index($type, "PrimitiveDrawing::") == 0)) {
                $self->draw(((length("PrimitiveDrawing::")) >= 0 && (length("PrimitiveDrawing::")) <= length($type) ? substr($type, (length("PrimitiveDrawing::"))) : java::lang::Object::jsubstring($type, (length("PrimitiveDrawing::")))), $parameters);
                return;
            }
            if (($type eq "Montre") || ($type eq "Cache") || ($type eq "Show") || ($type eq "Hide")) {
                $self->target($parameters->[0])->setVisible(($type eq "Montre") || ($type eq "Show"));
                return;
            }
            my $separator = rindex($type, "::");
            if ($separator > 0) {
                my $member = (($separator + 2) >= 0 && ($separator + 2) <= length($type) ? substr($type, ($separator + 2)) : java::lang::Object::jsubstring($type, ($separator + 2)));
                if ((index($member, "SetProperty") == 0) && scalar(@{$parameters}) == 3) {
                    my $behavior = ("" . (($self->{arguments}->getOrDefault($parameters->[1], $parameters->[1]) // 'null')));
                    my $path = $self->propertyPath($behavior, ((length("SetProperty")) >= 0 && (length("SetProperty")) <= length($member) ? substr($member, (length("SetProperty"))) : java::lang::Object::jsubstring($member, (length("SetProperty")))));
                    $self->{variables}->set(do { my $jc = $self->target($parameters->[0])->{gdObject}; $jc }, $path, $self->truth($parameters->[2]));
                    return;
                }
                if ((index($member, "SetProperty") == 0) && scalar(@{$parameters}) == 4) {
                    my $behavior = ("" . (($self->{arguments}->getOrDefault($parameters->[1], $parameters->[1]) // 'null')));
                    my $path = $self->propertyPath($behavior, ((length("SetProperty")) >= 0 && (length("SetProperty")) <= length($member) ? substr($member, (length("SetProperty"))) : java::lang::Object::jsubstring($member, (length("SetProperty")))));
                    my $owner = $self->target($parameters->[0])->{gdObject};
                    if ((Scalar::Util::blessed($self->{variables}->get($owner, $path)) && $self->{variables}->get($owner, $path)->isa('String'))) {
                        $self->{variables}->set($owner, $path, $self->text($parameters->[3]));
                    } else {
                        $self->assign($owner, $path, $parameters->[2], $parameters->[3]);
                    }
                    return;
                }
                if (scalar(@{$parameters}) >= 4 && java::lang::Object::jequals($parameters->[2], "=")) {
                    my $node = $self->{game}->extensionNode((join("__", split(quotemeta("::"), $type, -1)) // 'null') . "GDNode", $self->{registry});
                    my $objects = [$self, $self->target($parameters->[0]), $parameters->[1], ("" . (java::lang::Object::jdouble_text($self->number($parameters->[3]))))];
                    $node->processExtensionParams($objects, [(0) x (4)], [(0) x (4)], [(0.0) x (4)]);
                    return;
                }
            }
            if ((index($type, ($self->{extension} // 'null') . "::") == 0)) {
                $self->dispatch($type, $parameters);
                return;
            }
            die java::lang::Throwable::jnew('java::lang::UnsupportedOperationException', "Extension action " . ($type // 'null'));
    }
    

    # throws Exception
    sub setResult {
        my ($self, $expression) = @_;
        return $self->SUPER::setResult(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setResult');
            $self->{result} = $self->number($expression);
    }
    }


use java::lang::Object ();
use java::lang::StringBuilder ();
# use java::lang::reflect::Array ();
use java::util::ArrayList ();
# use java::util::Arrays ();
use java::util::HashMap ();
# use java::util::Map ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDRichText ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawing ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::canvas::GDSceneGlobals ();
use org::allbinary::game::canvas::GDInstructionOperands ();
# lazy: use org::allbinary::game::canvas::GDShadowClones ();
use java::lang::System ();
# lazy: use org::allbinary::game::canvas::GDInstruction ();

1;

