# Generated Code Do Not Modify

# Local save slots for primitive scene variables and sprite placements. 
package org::allbinary::game::canvas::GDSceneSave;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

our $DEFAULT = "default";

sub _init_fields {
    my ($self) = @_;
    $self->{settings} = 'java::util::HashMap'->new();
    $self->{saveFrame} = -1;
    $self->{loadFrame} = -1;
    $self->{lastSave} = -1;
    $self->{lastLoad} = -1;
    $self->{saved} = 0 unless exists $self->{saved};
    $self->{loaded} = 0 unless exists $self->{loaded};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub clear {
    my ($self) = @_;
        $self->{saveFrame} = -1;
        $self->{loadFrame} = -1;
        $self->{lastSave} = -1;
        $self->{lastLoad} = -1;
        $self->{settings}->clear();
}


sub configure {
    my ($self, $name, $standard, $profiles) = @_;
        $self->{settings}->put($name, 'org::allbinary::game::canvas::Profiles'->new($standard, $profiles));
}


sub completed {
    my ($self, $save, $success, $frame) = @_;
        return ($save ? $self->{saveFrame} == $frame && $self->{saved} == $success : $self->{loadFrame} == $frame && $self->{loaded} == $success);
}


sub elapsed {
    my ($self, $save, $now) = @_;
        my $then = ($save ? $self->{lastSave} : $self->{lastLoad});
        return ($then < 0 ? -1 : (do { use integer; $now - $then }) * 0.001);
}


sub allowed {
    my ($self, $variable, $profile) = @_;
        if ($self->{settings}->containsKey($variable)) {
            return $self->{settings}->get($variable)->allows($profile);
        }
        return (length($profile) == 0) || ($org::allbinary::game::canvas::GDSceneSave::DEFAULT eq ($profile // "\x{110000}"));
}


# throws Exception
sub variables {
    my ($self, $vars, $scope, $names, $profile, $data, $save) = @_;
        for my $name (@{java::lang::Object::jforeach($names)}) {
            if (!($self->allowed($name, $profile))) {
                next;
            }
            if ($save) {
                my $value = $vars->get($scope, $name);
                if ((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value)) || (defined($value) && !ref($value)) || (Scalar::Util::blessed($value) && $value->isa('Boolean'))) {
                    $data->put($name, $value);
                }
            } elsif ($data->has($name)) {
                $vars->set($scope, $name, $data->get($name));
            }
        }
}


# throws Exception
sub capture {
    my ($class, $factory) = @_;
        my $records = ($java::lang::Object::jloaded{'org::json::me::JSONArray'} // java::lang::Object::jload('org::json::me::JSONArray'))->new();
        for (my $i = 0; $i < $factory->{instances}->size(); $i++) {
            my $layer = $factory->{instances}->get($i);
            if ($layer->isDestroyed()) {
                next;
            }
            my $anyType = $layer->{gdObject};
            my $row = ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new();
            $row->put("x", $anyType->X());
            $row->put("y", $anyType->Y());
            $row->put("angle", $anyType->Angle());
            $row->put("animation", $anyType->{animation});
            $row->put("z", $anyType->{zOrder});
            $row->put("layer", $anyType->{gdLayerName});
            $row->put("visible", $layer->isVisible());
            $records->put($row);
        }
        return $records;
}


# throws Exception
sub restore {
    my ($class, $state, $factory, $records) = @_;
        for (my $i = (((($factory->{instances}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= java::lang::Object::jstring_call($records, 'length'); $i--) {
            ($factory->{instances}->get($i))->setDestroyed(1);
        }
        for (my $i = 0; $i < java::lang::Object::jstring_call($records, 'length'); $i++) {
            my $row = $records->getJSONObject($i);
            my $x = $row->getInt("x");
            my $y = $row->getInt("y");
            my $layerName = $row->getString("layer");
            my $layer = ($i < $factory->{instances}->size() ? $factory->{instances}->get($i) : $factory->create($state, $x, $y, $layerName));
            my $anyType = $layer->{gdObject};
            $anyType->{gdLayerName} = $layerName;
            $anyType->{zOrder} = $row->getInt("z");
            $layer->setPosition($x, $y, $anyType->{zOrder});
            $layer->updateGDObject(0);
            if ($anyType->setAnimationByIndex($row->getInt("animation"))) {
                $layer->resetAnimation();
            }
            $anyType->setAngle(((int($row->getInt("angle")) + 32768) % 65536 - 32768), $layer);
            if ($state->hasPhysics()) {
                $state->physics()->restorePlacement($layer);
            }
            $layer->setVisible($row->getBoolean("visible"));
        }
}


sub run {
    my ($self, $state, $scene, $globals, $definition, $slot, $profile, $save, $client) = @_;
        my $name = "GDState_" . (join("_", split(quotemeta("\\"), join("_", split(quotemeta("/"), $slot, -1)), -1)) // 'null');
        try {
            my $data = undef;
            if ($save) {
                $data = ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new();
                $data->put("globals", ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new());
                $data->put("scene", ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new());
                $data->put("sprites", ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new());
            } else {
                $data = $state->load($name, $client, 0)->getJSONObject("snapshot")->getJSONObject("value");
            }
            $self->variables(do { my $jc = $state->{variables}; $jc }, $globals, do { my $jc = $definition->{globals}; $jc }, $profile, $data->getJSONObject("globals"), $save);
            $self->variables(do { my $jc = $state->{variables}; $jc }, $scene, do { my $jc = $definition->{locals}; $jc }, $profile, $data->getJSONObject("scene"), $save);
            my $sprites = $data->getJSONObject("sprites");
            for my $type (@{java::lang::Object::jforeach($definition->{types}->keySet())}) {
                if (!($definition->{profiles}->get($type)->allows($profile))) {
                    next;
                }
                my $factory = $definition->{types}->get($type);
                if ($save) {
                    $sprites->put($type, 'org::allbinary::game::canvas::GDSceneSave'->capture($factory));
                } elsif ($sprites->has($type)) {
                    'org::allbinary::game::canvas::GDSceneSave'->restore($state, $factory, $sprites->getJSONArray($type));
                }
            }
            if ($save) {
                $state->storeValue($name, ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new(), "snapshot", $data, $client);
                $self->{lastSave} = $state->sceneTime();
                $self->{saved} = 1;
            } else {
                $self->{lastLoad} = $state->sceneTime();
                $self->{loaded} = 1;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $failure = $jexception;
            if ($save) {
                $self->{saved} = 0;
            } else {
                $self->{loaded} = 0;
            }
            } else { die $jexception; }}
        if ($save) {
            $self->{saveFrame} = $state->frameIndex();
        } else {
            $self->{loadFrame} = $state->frameIndex();
        }
        return ($save ? $self->{saved} : $self->{loaded});
}
{
    package org::allbinary::game::canvas::Profiles;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{standard} = 0 unless exists $self->{standard};
        $self->{names} = undef unless exists $self->{names};
    }
    

    sub new {
        my ($class, $standard, $names) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{standard} = $standard;
            $self->{names} = [split(",", $names)];
        return $self;
    }
    

    sub allows {
        my ($self, $profile) = @_;
            for my $candidate (@{java::lang::Object::jforeach([split(",", $profile)])}) {
                my $value = ($candidate =~ s/^\s+|\s+$//gr);
                if (((length($value) == 0) || (($org::allbinary::game::canvas::GDSceneSave::DEFAULT // java::lang::Object::jstatic('org::allbinary::game::canvas::GDSceneSave', 'DEFAULT')) eq $value)) && $self->{standard}) {
                    return 1;
                }
                if ((length($value) == 0)) {
                    next;
                }
                for my $name (@{java::lang::Object::jforeach($self->{names})}) {
                    if (($value eq ($name =~ s/^\s+|\s+$//gr))) {
                        return 1;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::Definition;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{profiles} = 'java::util::HashMap'->new();
        $self->{types} = 'java::util::HashMap'->new();
        $self->{globals} = 'java::util::ArrayList'->new();
        $self->{locals} = 'java::util::ArrayList'->new();
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    

    sub variable {
        my ($self, $name, $global) = @_;
            if ($global) {
                $self->{globals}->add($name);
            } else {
                $self->{locals}->add($name);
            }
    }
    

    sub anyType {
        my ($self, $name, $factory, $standard, $profiles) = @_;
            $self->{profiles}->put($name, 'org::allbinary::game::canvas::Profiles'->new($standard, $profiles));
            $self->{types}->put($name, $factory);
    }
    }


use java::lang::Object ();
use java::util::ArrayList ();
use java::util::HashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();

1;

