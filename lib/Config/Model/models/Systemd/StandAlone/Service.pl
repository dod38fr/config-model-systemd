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
        'config_class_name' => 'Systemd::Section::Service',
        'name' => 'Service',
        'type' => 'node'
      },
      {
        'config_class_name' => 'Systemd::Section::ServiceUnit',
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
    'name' => 'Systemd::StandAlone::Service',
    'rw_config' => {
      'auto_create' => '1',
      'auto_delete' => '1',
      'backend' => 'Systemd::Unit'
    }
  }
]
;
