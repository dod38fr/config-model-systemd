use strict;
use warnings;
use v5.20;
use utf8;

return [
  {
    'accept' => [
      '.*',
      {
        'type' => 'leaf',
        'value_type' => 'uniline',
        'warn' => 'Unexpected systemd parameter. Please contact cme author to update systemd model.'
      }
    ],
    'element' => [
      {
        'config_class_name' => 'Systemd::Section::Timer',
        'name' => 'Timer',
        'type' => 'node'
      },
      {
        'config_class_name' => 'Systemd::Section::TimerUnit',
        'name' => 'Unit',
        'type' => 'node'
      },
      {
        'config_class_name' => 'Systemd::Section::Install',
        'name' => 'Install',
        'type' => 'node'
      }
    ],
    'generated_by' => 'parse-man.pl from systemd doc',
    'name' => 'Systemd::StandAlone::Timer',
    'rw_config' => {
      'auto_create' => '1',
      'auto_delete' => '1',
      'backend' => 'Systemd::Unit'
    }
  }
]
;
