# Generated Code Do Not Modify

# Shared state of the objective, inventory and pause panels in a scene. 
package org::allbinary::game::canvas::GDQuestUI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Time::HiRes ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{items} = 'java::util::LinkedHashMap'->new();
    $self->{enabled} = 0 unless exists $self->{enabled};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub panel {
    my ($self, $type, $title, $inventory, $w, $h) = @_;
        $self->{enabled} = 1;
        return 'org::allbinary::game::canvas::Panel'->new($self, $type, $title, $inventory, $w, $h);
}


sub reset {
    my ($self) = @_;
        $self->{items}->clear();
        $self->{enabled} = 0;
}


# throws Exception
sub quantity {
    my ($self, $data, $inventory, $id, $count) = @_;
        if (!($self->{items}->containsKey($id))) {
            $self->{items}->put($id, 'org::allbinary::game::canvas::GDQuestUI::Item'->new($id, 0));
        }
        my $total = List::Util::max(0, $count);
        $self->{items}->get($id)->{count} = $total;
        $data->{variables}->set($data->{scene}, "Inventories." . ($inventory // 'null') . "." . ($id // 'null') . ".Count", $total);
}


# throws Exception
sub process {
    my ($self, $data, $instruction) = @_;
        if (("InventoryUI::DefineItem" eq ($instruction // "\x{110000}"))) {
            $self->{items}->put($data->text($data->p(1)), 'org::allbinary::game::canvas::GDQuestUI::Item'->new($data->text($data->p(2)), ("Consumable" eq ($data->text($data->p(5)) // "\x{110000}"))));
            return 1;
        }
        if (("Inventories::SetItemCount" eq ($instruction // "\x{110000}"))) {
            $self->quantity($data, $data->text($data->p(3)), $data->text($data->p(4)), java::lang::Object::jd2i($data->n(2)));
            return 1;
        }
        if (("InventoryUI::AddItems" eq ($instruction // "\x{110000}")) || ("Inventories::RemoveItem" eq ($instruction // "\x{110000}"))) {
            my $id = $data->text($data->p(2));
            my $current = ($self->{items}->containsKey($id) ? $self->{items}->get($id)->{count} : 0);
            $self->quantity($data, $data->text($data->p(1)), $id, (((($current + (((substr($instruction, -length("RemoveItem")) eq "RemoveItem") ? -1 : java::lang::Object::jd2i($data->n(3))))) & 4294967295) ^ 2147483648) - 2147483648));
            return 1;
        }
        if (("Inventories::SetIsItemEquipped" eq ($instruction // "\x{110000}"))) {
            my $item = $self->{items}->get($data->text($data->p(2)));
            if (!defined($item)) {
                return 0;
            }
            $item->{equipped} = (lc("yes") eq lc($data->p(3)));
            return 1;
        }
        $data->collect($data->p(0), $data->{selection});
        my $accepted = 0;
        my $operation = do { my $js = $instruction; my $jsb = rindex($instruction, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) };
        for my $layer (@{java::lang::Object::jforeach($data->{selection})}) {
            if (!java::lang::Object::jsame($layer->{questPanel}, ($org::allbinary::game::canvas::Panel::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::Panel', 'EMPTY')))
            ) {
                $accepted |= $layer->{questPanel}->process($data, $layer, $operation);
            }
        }
        return $accepted;
}
{
    package org::allbinary::game::canvas::GDQuestUI::Task;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{title} = undef unless exists $self->{title};
        $self->{target} = 0 unless exists $self->{target};
        $self->{reward} = 0 unless exists $self->{reward};
        $self->{progress} = 0 unless exists $self->{progress};
        $self->{claimed} = 0 unless exists $self->{claimed};
    }
    

    sub new {
        my ($class, $title, $target, $reward) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{title} = $title;
            $self->{target} = List::Util::max(1, $target);
            $self->{reward} = $reward;
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::GDQuestUI::Item;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{name} = undef unless exists $self->{name};
        $self->{consumable} = 0 unless exists $self->{consumable};
        $self->{count} = 0 unless exists $self->{count};
        $self->{equipped} = 0 unless exists $self->{equipped};
    }
    

    sub new {
        my ($class, $name, $consumable) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{name} = $name;
            $self->{consumable} = $consumable;
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::Panel;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use parent -norequire,'java::lang::Object';
    
    tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::Panel'->new('org::allbinary::game::canvas::GDQuestUI'->new(), "", "", "", 0, 0) };

    sub _init_fields {
        my ($self) = @_;
        $self->{ui} = undef unless exists $self->{ui};
        $self->{type} = undef unless exists $self->{type};
        $self->{title} = undef unless exists $self->{title};
        $self->{inventory} = undef unless exists $self->{inventory};
        $self->{width} = 0 unless exists $self->{width};
        $self->{height} = 0 unless exists $self->{height};
        $self->{tasks} = 'java::util::LinkedHashMap'->new();
        $self->{opened} = 0 unless exists $self->{opened};
        $self->{interactive} = 1;
        $self->{closed} = -1;
        $self->{used} = -1;
        $self->{claimed} = -1;
        $self->{sampled} = -1;
        $self->{banner} = "";
        $self->{until} = 0 unless exists $self->{until};
        $self->{previousScale} = 1.0;
        $self->{markerX} = 0 unless exists $self->{markerX};
        $self->{markerY} = 0 unless exists $self->{markerY};
        $self->{pointing} = 0 unless exists $self->{pointing};
    }
    

    sub new {
        my ($class, $ui, $type, $title, $inventory, $width, $height) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{ui} = $ui;
            $self->{type} = $type;
            $self->{title} = $title;
            $self->{inventory} = $inventory;
            $self->{width} = $width;
            $self->{height} = $height;
        return $self;
    }
    

    sub show {
        my ($self, $state, $open) = @_;
            if ($self->{opened} == $open) {
                return;
            }
            if (("PauseDialog" eq ($self->{type} // "\x{110000}"))) {
                if ($open) {
                    $self->{previousScale} = $state->{timeScale};
                }
                $state->{timeScale} = ($open ? 0 : $self->{previousScale});
            }
            $self->{opened} = $open;
            if (!($open)) {
                $self->{closed} = $state->frameIndex();
            }
    }
    

    # throws Exception
    sub input {
        my ($self, $data, $layer) = @_;
            my $state = $data->{state};
            my $frame = $state->frameIndex();
            if ($frame == $self->{sampled}) {
                return;
            }
            $self->{sampled} = $frame;
            if ($self->{opened} && $state->justPressed("Escape") && !(("PauseDialog" eq ($self->{type} // "\x{110000}")))) {
                $self->show($state, 0);
            }
            if (!($self->{opened}) && !(("InventoryBar" eq ($self->{type} // "\x{110000}")))) {
                return;
            }
            if (("MissionsDialog" eq ($self->{type} // "\x{110000}"))) {
                my $row = 0;
                for my $task (@{java::lang::Object::jforeach($self->{tasks}->values())}) {
                    if (!($task->{claimed}) && $task->{progress} >= $task->{target} && $state->titleHit($layer, [$self->{width}, $self->{height}, 12, ((((54 + (((($row * 44) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{width} - 24) & 4294967295) ^ 2147483648) - 2147483648), 40]) == 0) {
                        $self->{claimed} = $frame;
                        $task->{claimed} = 1;
                        $data->{variables}->set($layer->{gdObject}, "ClaimedAmount", $task->{reward});
                    }
                    (++$row > 2147483647 && ($row = -2147483648));
                }
            } elsif (("PauseDialog" eq ($self->{type} // "\x{110000}"))) {
                if ($state->titleHit($layer, [$self->{width}, $self->{height}, 0, 50, $self->{width}, (((($self->{height} - 50) & 4294967295) ^ 2147483648) - 2147483648)]) == 0) {
                    $self->show($state, 0);
                }
            } elsif ($self->{interactive}) {
                my $slot = 0;
                for my $key (@{java::lang::Object::jforeach($self->{ui}->{items}->keySet())}) {
                    my $item = $self->{ui}->{items}->get($key);
                    if ($item->{count} < 1) {
                        next;
                    }
                    my $bar = ("InventoryBar" eq ($self->{type} // "\x{110000}"));
                    my $x = ($bar ? (((($slot * 84) & 4294967295) ^ 2147483648) - 2147483648) : 12);
                    my $y = ($bar ? 8 : ((((54 + (((($slot * 44) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648));
                    my $w = ($bar ? 80 : (((($self->{width} - 24) & 4294967295) ^ 2147483648) - 2147483648));
                    if ($item->{consumable} && ($state->justPressed("Num" . ((((($slot + 1) & 4294967295) ^ 2147483648) - 2147483648))) || $state->titleHit($layer, [$self->{width}, $self->{height}, $x, $y, $w, ($bar ? 88 : 40)]) == 0)) {
                        $self->{ui}->quantity($data, $self->{inventory}, $key, (((($item->{count} - 1) & 4294967295) ^ 2147483648) - 2147483648));
                        $self->{used} = $frame;
                        last;
                    }
                    (++$slot > 2147483647 && ($slot = -2147483648));
                }
            }
    }
    

    # throws Exception
    sub process {
        my ($self, $data, $layer, $op) = @_;
            my $state = $data->{state};
            $self->input($data, $layer);
            my ($mission, $task, $targets); for my $switch_value ($op) {
                my $switch_start = 14;
                    $switch_start = 0 if $switch_value eq "IsOpen";
                    $switch_start = 1 if $switch_value eq "WasClosed";
                    $switch_start = 2 if $switch_value eq "WasItemUsed";
                    $switch_start = 3 if $switch_value eq "WasRewardClaimed";
                    $switch_start = 4 if $switch_value eq "Toggle";
                    $switch_start = 5 if $switch_value eq "Open";
                    $switch_start = 6 if $switch_value eq "Close";
                    $switch_start = 7 if $switch_value eq "SetInteractive";
                    $switch_start = 8 if $switch_value eq "StartMission";
                    $switch_start = 9 if $switch_value eq "CompleteMission";
                    $switch_start = 10 if $switch_value eq "AddMission";
                    $switch_start = 10 if $switch_value eq "AddObjective";
                    $switch_start = 11 if $switch_value eq "AddObjectiveProgress";
                    $switch_start = 11 if $switch_value eq "CompleteObjective";
                    $switch_start = 11 if $switch_value eq "SetMissionProgress";
                    $switch_start = 11 if $switch_value eq "AddMissionProgress";
                    $switch_start = 12 if $switch_value eq "PointToObject";
                    $switch_start = 13 if $switch_value eq "ClearTarget";
                if ($switch_start <= 0) {
                    return $self->{opened};
                }
                if ($switch_start <= 1) {
                    return (0 + $self->{closed}) == $state->frameIndex();
                }
                if ($switch_start <= 2) {
                    return (0 + $self->{used}) == $state->frameIndex();
                }
                if ($switch_start <= 3) {
                    return do { my $jc = $self->{claimed}; $jc } == $state->frameIndex();
                }
                if ($switch_start <= 4) {
                    $self->show($state, !($self->{opened}));
                    last;
                }
                if ($switch_start <= 5) {
                    $self->show($state, 1);
                    last;
                }
                if ($switch_start <= 6) {
                    $self->show($state, 0);
                    last;
                }
                if ($switch_start <= 7) {
                    $self->{interactive} = (lc("yes") eq lc($data->p(1)));
                    last;
                }
                if ($switch_start <= 8) {
                    $self->{banner} = ($data->text($data->p(1)) // 'null') . "  -  " . ($data->text($data->p(2)) // 'null');
                    $self->{until} = int(Time::HiRes::time() * 1000) + 4000;
                    last;
                }
                if ($switch_start <= 9) {
                    $self->{banner} = "Mission complete!";
                    $self->{until} = int(Time::HiRes::time() * 1000) + 4000;
                    last;
                }
                if ($switch_start <= 10) {
                    $mission = ($op eq "AddMission");
                    $self->{tasks}->put($data->text($data->p(1)), 'org::allbinary::game::canvas::GDQuestUI::Task'->new($data->text($data->p(2)), java::lang::Object::jd2i($data->n(($mission ? 4 : 3))), ($mission ? java::lang::Object::jd2i($data->n(5)) : 0)));
                    last;
                }
                if ($switch_start <= 11) {
                    $task = $self->{tasks}->get($data->text($data->p(1)));
                    if (!defined($task)) {
                        return 0;
                    }
                    if (($op eq "CompleteObjective")) {
                        $task->{progress} = $task->{target};
                    } elsif (($op eq "SetMissionProgress")) {
                        $task->{progress} = java::lang::Object::jd2i($data->n(2));
                    } else {
                        $task->{progress} = (((((0 + $task->{progress}) + (java::lang::Object::jd2i($data->n(2)))) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                    last;
                }
                if ($switch_start <= 12) {
                    $targets = 'java::util::ArrayList'->new();
                    $data->collect($data->p(2), $targets);
                    $self->{pointing} = !($targets->isEmpty());
                    if ($self->{pointing}) {
                        $self->{markerX} = $targets->get(0)->{gdObject}->CenterX();
                        $self->{markerY} = (((($targets->get(0)->{gdObject}->Y() - 16) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                    last;
                }
                if ($switch_start <= 13) {
                    $self->{pointing} = 0;
                    last;
                }
                if ($switch_start <= 14) {
                    return 0;
                }
            }
            return 1;
    }
    

    sub paint {
        my ($self, $graphics, $x, $y) = @_;
            if ((substr($self->{type}, -length("Dialog")) eq "Dialog") && !($self->{opened})) {
                return;
            }
            my $oldFont = $graphics->getFont();
            my $oldColor = $graphics->getColor();
            try {
                $graphics->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), 16));
                if (($self->{type} eq "ObjectiveMarker")) {
                    if ($self->{pointing}) {
                        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, "V", $self->{markerX}, $self->{markerY});
                    }
                    return;
                }
                if (($self->{type} eq "MissionBanner")) {
                    if (int(Time::HiRes::time() * 1000) < $self->{until}) {
                        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $x, $y, $self->{width}, 46, 0x263e5b);
                        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $self->{banner}, (((($x + int($self->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + 23) & 4294967295) ^ 2147483648) - 2147483648));
                    }
                    return;
                }
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $x, $y, $self->{width}, $self->{height}, 0x162840);
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $self->{title}, (((($x + int($self->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + 18) & 4294967295) ^ 2147483648) - 2147483648));
                if (($self->{type} eq "PauseDialog")) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, "Resume", (((($x + int($self->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int($self->{height} / 2)) & 4294967295) ^ 2147483648) - 2147483648));
                } elsif ((index($self->{type}, "Inventory") == 0)) {
                    my $slot = 0;
                    for my $item (@{java::lang::Object::jforeach($self->{ui}->{items}->values())}) {
                        if ($item->{count} < 1) {
                            next;
                        }
                        my $bar = ($self->{type} eq "InventoryBar");
                        my $left = ($bar ? (((($x + (((($slot * 84) & 4294967295) ^ 2147483648) - 2147483648) + 2) & 4294967295) ^ 2147483648) - 2147483648) : (((($x + 12) & 4294967295) ^ 2147483648) - 2147483648));
                        my $top = ($bar ? (((($y + 10) & 4294967295) ^ 2147483648) - 2147483648) : (((($y + 54 + (((($slot * 44) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648));
                        my $w = ($bar ? 80 : (((($self->{width} - 24) & 4294967295) ^ 2147483648) - 2147483648));
                        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $left, $top, $w, ($bar ? 86 : 40), ($item->{equipped} ? 0x236e72 : 0x34516c));
                        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $item->{name}, (((($left + int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($top + (($bar ? 26 : 20))) & 4294967295) ^ 2147483648) - 2147483648));
                        if ($bar) {
                            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, "x" . $item->{count}, (((($left + int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($top + 60) & 4294967295) ^ 2147483648) - 2147483648));
                        }
                        (++$slot > 2147483647 && ($slot = -2147483648));
                    }
                } else {
                    my $row = 0;
                    for my $task (@{java::lang::Object::jforeach($self->{tasks}->values())}) {
                        my $progress = List::Util::min($task->{progress}, $task->{target}) . " / " . $task->{target};
                        my $done = $task->{progress} >= $task->{target};
                        my $claim = !($task->{claimed}) && $done && $task->{reward} > 0;
                        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($graphics, ($task->{title} // 'null') . "   " . ((($claim ? "Claim " . $task->{reward} : $progress)) // 'null'), (((($x + 15) & 4294967295) ^ 2147483648) - 2147483648), (((($y + (($self->{opened} ? ((((74 + ((((44 * $row) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648) : ((((45 + ((((25 * $row) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648), ($done ? 0x8ce6aa : 0xe4edf4));
                        (++$row > 2147483647 && ($row = -2147483648));
                    }
                }
            } catch ($exception) { die $exception; } finally {
                $graphics->setFont($oldFont);
                $graphics->setColor($oldColor);
            }
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::ArrayList ();
use java::util::LinkedHashMap ();
use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
use java::lang::System ();
# lazy: use org::allbinary::game::canvas::GDSettingsDialog ();

1;

