# Generated Code Do Not Modify

package org::allbinary::game::canvas::GDInstructionVariables;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Scalar::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{dynamic} = 'java::util::WeakHashMap'->new();
    $self->{fields} = 'java::util::HashMap'->new();
    $self->{removed} = {};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub reset {
    my ($self) = @_;
        $self->{dynamic}->clear();
}


sub field {
    my ($self, $owner, $key) = @_;
        my $type = ref($owner);
        if (!($self->{fields}->containsKey($type))) {
            my $names = 'java::util::HashMap'->new();
            for my $field (@{java::lang::Object::jforeach($type->getFields())}) {
                if (!('java::lang::reflect::Modifier'->isStatic($field->getModifiers()))) {
                    my $previous = $names->get($field->getName());
                    if (!defined($previous) || $previous->getDeclaringClass()->isAssignableFrom($field->getDeclaringClass())) {
                        $names->put($field->getName(), $field);
                    }
                }
            }
            $self->{fields}->put($type, $names);
        }
        if (!((length($key) == 0)) && ((0 < length($key) ? substr($key, 0, 1) : java::lang::Object::jsioobe(0, $key)) =~ /^\d$/)) {
            return $self->{fields}->get($type)->get("_" . ($key // 'null'));
        }
        return $self->{fields}->get($type)->get($key);
}


# throws Exception
sub get {
    my ($self, $owner, $path) = @_;
        if (!defined($owner) || java::lang::Object::jsame($owner, $self->{removed})
            ) {
            return $self->{removed};
        }
        my $dot = index($path, ".");
        if ($dot > 0) {
            return $self->get($self->get($owner, (($dot) <= length($path) && ($dot) >= 0 ? substr($path, 0, ($dot)) : java::lang::Object::jsubstring($path, 0, ($dot)))), (($dot + 1) >= 0 && ($dot + 1) <= length($path) ? substr($path, ($dot + 1)) : java::lang::Object::jsubstring($path, ($dot + 1))));
        }
        if (ref($owner)->isArray() && !((length($path) == 0)) && ((0 < length($path) ? substr($path, 0, 1) : java::lang::Object::jsioobe(0, $path)) =~ /^\d$/)) {
            my $index = java::lang::Object::jparse_int($path);
            if ($index >= 0 && $index < 'java::lang::reflect::Array'->getLength($owner)) {
                return 'java::lang::reflect::Array'->get($owner, $index);
            }
        }
        if (((Scalar::Util::blessed($owner) && $owner->isa('java::util::ArrayList')) || (Scalar::Util::blessed($owner) && $owner->isa('org::allbinary::util::BasicArrayList'))) && !((length($path) == 0)) && ((0 < length($path) ? substr($path, 0, 1) : java::lang::Object::jsioobe(0, $path)) =~ /^\d$/)) {
            my $index = java::lang::Object::jparse_int($path);
            if ((Scalar::Util::blessed($owner) && $owner->isa('java::util::ArrayList'))) {
                my $list = $owner;
                return ($index < $list->size() ? $list->get($index) : $self->{removed});
            }
            my $list = $owner;
            return ($index < $list->size() ? $list->get($index) : $self->{removed});
        }
        if ((Scalar::Util::blessed($owner) && $owner->isa('java::util::Map'))) {
            return ($owner)->get($path);
        }
        if ($self->{dynamic}->containsKey($owner) && $self->{dynamic}->get($owner)->containsKey($path)) {
            return $self->{dynamic}->get($owner)->get($path);
        }
        my $field = $self->field($owner, $path);
        if (!defined($field)) {
            if ((Scalar::Util::blessed($owner) && $owner->isa('org::allbinary::game::canvas::GDVariableNames'))) {
                my $value = ($owner)->getVariableByName($path);
                if (!java::lang::Object::jsame($value, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDVariableNameUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GDVariableNameUtil'))->getInstance()->{NOT_FOUND})
            ) {
                    return $value;
                }
            }
            return $self->{removed};
        }
        return $field->get($owner);
}


# throws Exception
sub has {
    my ($self, $owner, $path) = @_;
        if (index($path, ".") > 0) {
            my $dot = index($path, ".");
            return $self->has($owner, (($dot) <= length($path) && ($dot) >= 0 ? substr($path, 0, ($dot)) : java::lang::Object::jsubstring($path, 0, ($dot)))) && $self->has($self->get($owner, (($dot) <= length($path) && ($dot) >= 0 ? substr($path, 0, ($dot)) : java::lang::Object::jsubstring($path, 0, ($dot)))), (($dot + 1) >= 0 && ($dot + 1) <= length($path) ? substr($path, ($dot + 1)) : java::lang::Object::jsubstring($path, ($dot + 1))));
        }
        my $value = $self->get($owner, $path);
        return !java::lang::Object::jsame($value, $self->{removed})
             && defined($value);
}


sub convert {
    my ($class, $type, $value) = @_;
        if (($type // "\x{110000}") eq ('String' // "\x{110000}")) {
            return java::lang::Object::jstring($value);
        }
        if ((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value))) {
            my $number = $value;
            if (java::lang::Object::jsame($type, ($Integer::TYPE // java::lang::Object::jstatic('Integer', 'TYPE')))
            ) {
                return int($number // java::lang::Object::jnpe());
            }
            if (java::lang::Object::jsame($type, ($Long::TYPE // java::lang::Object::jstatic('Long', 'TYPE')))
            ) {
                return int($number // java::lang::Object::jnpe());
            }
            if (java::lang::Object::jsame($type, ($Float::TYPE // java::lang::Object::jstatic('Float', 'TYPE')))
            ) {
                return ($number // java::lang::Object::jnpe());
            }
            if (java::lang::Object::jsame($type, ($Double::TYPE // java::lang::Object::jstatic('Double', 'TYPE')))
            ) {
                return ($number // java::lang::Object::jnpe());
            }
            if (java::lang::Object::jsame($type, ($Short::TYPE // java::lang::Object::jstatic('Short', 'TYPE')))
            ) {
                return int($number // java::lang::Object::jnpe());
            }
        }
        return $value;
}


# throws Exception
sub set {
    my ($self, $owner, $path, $value) = @_;
        if ((length($path) == 0)) {
            return;
        }
        my $dot = index($path, ".");
        if ($dot > 0) {
            my $name = (($dot) <= length($path) && ($dot) >= 0 ? substr($path, 0, ($dot)) : java::lang::Object::jsubstring($path, 0, ($dot)));
            if (!($self->has($owner, $name))) {
                $self->set($owner, $name, 'java::util::HashMap'->new());
            }
            $self->set($self->get($owner, $name), (($dot + 1) >= 0 && ($dot + 1) <= length($path) ? substr($path, ($dot + 1)) : java::lang::Object::jsubstring($path, ($dot + 1))), $value);
            return;
        }
        if (ref($owner)->isArray() && ((0 < length($path) ? substr($path, 0, 1) : java::lang::Object::jsioobe(0, $path)) =~ /^\d$/) && !java::lang::Object::jsame($value, $self->{removed})
            ) {
            my $index = java::lang::Object::jparse_int($path);
            if ($index >= 0 && $index < 'java::lang::reflect::Array'->getLength($owner)) {
                'java::lang::reflect::Array'->set($owner, $index, 'org::allbinary::game::canvas::GDInstructionVariables'->convert(ref($owner)->getComponentType(), $value));
                return;
            }
        }
        if ((Scalar::Util::blessed($owner) && $owner->isa('java::util::Map'))) {
            my $values = $owner;
            if (java::lang::Object::jsame($value, $self->{removed})
            ) {
                $values->remove($path);
            } else {
                $values->put($path, $value);
            }
            return;
        }
        my $field = $self->field($owner, $path);
        if (!defined($field) && !java::lang::Object::jsame($value, $self->{removed})
             && (Scalar::Util::blessed($owner) && $owner->isa('org::allbinary::game::canvas::GDVariableNames')) && ($owner)->setVariableByName($path, $value)) {
            return;
        }
        if (defined($field) && !java::lang::Object::jsame($value, $self->{removed})
             && !('java::lang::reflect::Modifier'->isFinal($field->getModifiers())) && (!($field->getType()->isPrimitive()) || !(((defined($value) && !ref($value))))) && (!(ref($value)->isArray()) || $field->getType()->isAssignableFrom(ref($value)))) {
            $field->set($owner, 'org::allbinary::game::canvas::GDInstructionVariables'->convert($field->getType(), $value));
            if ($self->{dynamic}->containsKey($owner)) {
                $self->{dynamic}->get($owner)->remove($path);
            }
        } else {
            $self->putDynamic($owner, $path, $value);
        }
}


sub putDynamic {
    my ($self, $owner, $path, $value) = @_;
        if (!($self->{dynamic}->containsKey($owner))) {
            $self->{dynamic}->put($owner, 'java::util::HashMap'->new());
        }
        $self->{dynamic}->get($owner)->put($path, $value);
}


# throws Exception
sub appendAll {
    my ($self, $owner, $source, $name) = @_;
        my $array = $self->get($owner, $source);
        my $target = $self->get($owner, $name);
        if ((ref($array) eq 'ARRAY') && (ref($target) eq 'ARRAY')) {
            my $rows = $array;
            my $previous = $target;
            my $joined = [(undef) x (((((scalar(@{$previous}) + scalar(@{$rows})) & 4294967295) ^ 2147483648) - 2147483648))];
            java::lang::System::arraycopy($previous, 0, $joined, 0, scalar(@{$previous}));
            for (my $index = 0; $index < scalar(@{$rows}); $index++) {
                do { my $ja = $joined; my $ji = scalar(@{$previous}) + $index; $ja->[$ji] = 'java::util::Arrays'->copyOf($rows->[$index], scalar(@{$rows->[$index]})) };
            }
            $self->set($owner, $name, $joined);
            return;
        }
        my $start = 'java::lang::reflect::Array'->getLength($target);
        my $size = 'java::lang::reflect::Array'->getLength($array);
        my $result = 'java::lang::reflect::Array'->newInstance(ref($target)->getComponentType(), (((($start + $size) & 4294967295) ^ 2147483648) - 2147483648));
        java::lang::System::arraycopy($target, 0, $result, 0, $start);
        for (my $i = 0; $i < $size; $i++) {
            my $value = 'java::lang::reflect::Array'->get($array, $i);
            if ((ref($value) eq 'ARRAY')) {
                'java::lang::reflect::Array'->set($result, (((($start + $i) & 4294967295) ^ 2147483648) - 2147483648), 'java::util::Arrays'->copyOf($value, scalar(@{($value)})));
            } else {
                'java::lang::reflect::Array'->set($result, (((($start + $i) & 4294967295) ^ 2147483648) - 2147483648), $value);
            }
        }
        $self->set($owner, $name, $result);
}


# throws Exception
sub reorder {
    my ($self, $owner, $name, $shuffle) = @_;
        my $array = $self->get($owner, $name);
        for (my $i = 'java::lang::reflect::Array'->getLength($array) - 1; $i > 0; $i--) {
            if ($shuffle) {
                my $pick = java::lang::Object::jd2i((rand() * ((((($i + 1) & 4294967295) ^ 2147483648) - 2147483648))));
                my $value = 'java::lang::reflect::Array'->get($array, $i);
                'java::lang::reflect::Array'->set($array, $i, 'java::lang::reflect::Array'->get($array, $pick));
                'java::lang::reflect::Array'->set($array, $pick, $value);
            } else {
                my $minimum = $i;
                for (my $j = 0; $j < $i; $j++) {
                    if ((java::lang::Object::jstring('java::lang::reflect::Array'->get($array, $j)) + 0) < (java::lang::Object::jstring('java::lang::reflect::Array'->get($array, $minimum)) + 0)) {
                        $minimum = $j;
                    }
                }
                my $value = 'java::lang::reflect::Array'->get($array, $i);
                'java::lang::reflect::Array'->set($array, $i, 'java::lang::reflect::Array'->get($array, $minimum));
                'java::lang::reflect::Array'->set($array, $minimum, $value);
            }
        }
}


# throws Exception
sub pushString {
    my ($self, $owner, $path, $value) = @_;
        my $current = $self->get($owner, $path);
        my $size = (defined($current) && ref($current)->isArray() ? 'java::lang::reflect::Array'->getLength($current) : 0);
        my $result = [(undef) x ((((($size + 1) & 4294967295) ^ 2147483648) - 2147483648))];
        for (my $index = 0; $index < $size; $index++) {
            $result->[$index] = ("" . (('java::lang::reflect::Array'->get($current, $index) // 'null')));
        }
        $result->[$size] = $value;
        $self->set($owner, $path, $result);
}


# throws Exception
sub removeChild {
    my ($self, $owner, $path, $child) = @_;
        if ($self->has($owner, $path)) {
            $self->set($self->get($owner, $path), $child, $self->{removed});
        }
}


# throws Exception
sub childKeys {
    my ($self, $owner, $path) = @_;
        if (!($self->has($owner, $path))) {
            return [(undef) x (0)];
        }
        my $value = $self->get($owner, $path);
        if ((Scalar::Util::blessed($value) && $value->isa('java::util::Map'))) {
            my $names = 'java::util::ArrayList'->new();
            for my $key (@{java::lang::Object::jforeach(($value)->keySet())}) {
                $names->add(("" . (($key // 'null'))));
            }
            return $names->toArray([(undef) x (0)]);
        }
        if (ref($value)->isArray() || (Scalar::Util::blessed($value) && $value->isa('java::util::ArrayList')) || (Scalar::Util::blessed($value) && $value->isa('org::allbinary::util::BasicArrayList'))) {
            my $indices = [(undef) x ($self->count($owner, $path))];
            for (my $index = 0; $index < scalar(@{$indices}); $index++) {
                $indices->[$index] = ("" . ($index));
            }
            return $indices;
        }
        if ((defined($value) && !ref($value)) || (Scalar::Util::blessed($value) && $value->isa('Boolean')) || (defined($value) && !ref($value) && Scalar::Util::looks_like_number($value))) {
            return [(undef) x (0)];
        }
        my $names = 'java::util::ArrayList'->new();
        for my $field (@{java::lang::Object::jforeach(ref($value)->getFields())}) {
            if (!('java::lang::reflect::Modifier'->isStatic($field->getModifiers()))) {
                $names->add($field->getName());
            }
        }
        return $self->structureKeys($value, $names->toArray([(undef) x (0)]));
}


# throws Exception
sub structureKeys {
    my ($self, $structure, $declared) = @_;
        my $names = 'java::util::ArrayList'->new();
        for my $name (@{java::lang::Object::jforeach($declared)}) {
            if ($self->has($structure, $name)) {
                $names->add($name);
            }
        }
        if ($self->{dynamic}->containsKey($structure)) {
            for my $name (@{java::lang::Object::jforeach($self->{dynamic}->get($structure)->keySet())}) {
                if (!($names->contains($name)) && $self->has($structure, $name)) {
                    $names->add($name);
                }
            }
        }
        return $names->toArray([(undef) x (0)]);
}


# throws Exception
sub count {
    my ($self, $owner, $name) = @_;
        if (!($self->has($owner, $name))) {
            return 0;
        }
        my $value = $self->get($owner, $name);
        if (ref($value)->isArray()) {
            return (((('java::lang::reflect::Array'->getLength($value)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        if ((Scalar::Util::blessed($value) && $value->isa('java::util::Map'))) {
            return ($value)->size();
        }
        if ((Scalar::Util::blessed($value) && $value->isa('java::util::ArrayList'))) {
            return ($value)->size();
        }
        if ((Scalar::Util::blessed($value) && $value->isa('org::allbinary::util::BasicArrayList'))) {
            return ($value)->size();
        }
        if ((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value)) || (defined($value) && !ref($value)) || (Scalar::Util::blessed($value) && $value->isa('Boolean'))) {
            return 0;
        }
        my $count = 0;
        for my $field (@{java::lang::Object::jforeach(ref($value)->getDeclaredFields())}) {
            if ('java::lang::reflect::Modifier'->isPublic($field->getModifiers()) && !('java::lang::reflect::Modifier'->isStatic($field->getModifiers())) && $self->has($value, $field->getName())) {
                (++$count > 2147483647 && ($count = -2147483648));
            }
        }
        return $count;
}


# throws Exception
sub removeAt {
    my ($self, $owner, $path, $index) = @_;
        if (!($self->has($owner, $path))) {
            return;
        }
        my $current = $self->get($owner, $path);
        if (!(ref($current)->isArray()) && !(((Scalar::Util::blessed($current) && $current->isa('org::allbinary::util::BasicArrayList')))) && !(((Scalar::Util::blessed($current) && $current->isa('java::util::ArrayList'))))) {
            return;
        }
        my $size = $self->count($owner, $path);
        my $position = ($index < 0 ? List::Util::max(0, (((($size + $index) & 4294967295) ^ 2147483648) - 2147483648)) : $index);
        if ($position >= $size) {
            return;
        }
        if ((Scalar::Util::blessed($current) && $current->isa('java::util::ArrayList'))) {
            ($current)->remove($position);
            return;
        }
        $self->resize($owner, $path, $position, 0, 0);
}


# throws Exception
sub resize {
    my ($self, $owner, $name, $index, $number, $push) = @_;
        if (!($self->has($owner, $name))) {
            if ($push) {
                $self->set($owner, $name, [$number]);
            }
            return;
        }
        my $array = $self->get($owner, $name);
        my $size = $self->count($owner, $name);
        if (!($push) && ($index < 0 || $index >= $size)) {
            return;
        }
        if ((Scalar::Util::blessed($array) && $array->isa('org::allbinary::util::BasicArrayList'))) {
            my $list = $array;
            if ($push) {
                $list->add(("" . (java::lang::Object::jdouble_text($number))));
            } else {
                $list->remove($index);
            }
            return;
        }
        my $type = ref($array)->getComponentType();
        if (!defined($type)) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Expected array " . ($name // 'null'));
        }
        my $result = 'java::lang::reflect::Array'->newInstance($type, ($push ? (((($size + 1) & 4294967295) ^ 2147483648) - 2147483648) : (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648)));
        if ($push) {
            java::lang::System::arraycopy($array, 0, $result, 0, $size);
            'java::lang::reflect::Array'->set($result, $size, 'org::allbinary::game::canvas::GDInstructionVariables'->convert($type, $number));
        } else {
            java::lang::System::arraycopy($array, 0, $result, 0, $index);
            java::lang::System::arraycopy($array, (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648), $result, $index, (((($size - $index - 1) & 4294967295) ^ 2147483648) - 2147483648));
        }
        $self->set($owner, $name, $result);
}


# throws Exception
sub collect {
    my ($self, $owner, $anyType, $layers) = @_;
        my $list = ($anyType // 'null') . "GDGameLayerList";
        if ($self->has($owner, $list)) {
            $self->collectList($self->get($owner, $list), $layers);
        } elsif ($self->has($owner, ($list // 'null') . "OfList")) {
            $self->collectList($self->get($owner, ($list // 'null') . "OfList"), $layers);
        } elsif ((Scalar::Util::blessed($owner) && $owner->isa('org::allbinary::game::canvas::GDSceneGlobals'))) {
            my $state = ($owner)->{instructions};
            if ($state->{layerListMap}->containsKey($anyType)) {
                $self->collectList($state->{layerListMap}->get($anyType), $layers);
            }
        }
}


sub collectList {
    my ($self, $list, $layers) = @_;
        for (my $index = 0; $index < $list->size(); $index++) {
            my $element = $list->get($index);
            if ((Scalar::Util::blessed($element) && $element->isa('org::allbinary::game::layer::GDGameLayer'))) {
                $layers->add($element);
            } elsif ((Scalar::Util::blessed($element) && $element->isa('org::allbinary::util::BasicArrayList'))) {
                $self->collectList($element, $layers);
            }
        }
}

use java::lang::Object ();
# use java::lang::reflect::Array ();
use java::lang::reflect::Field ();
# use java::lang::reflect::Modifier ();
use java::util::ArrayList ();
# use java::util::Arrays ();
use java::util::HashMap ();
# use java::util::Map ();
use java::util::WeakHashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::canvas::GDVariableNameUtil ();
use java::lang::System ();

1;

