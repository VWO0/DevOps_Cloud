file { '/tmp/lw6-web':
  ensure => directory,
  mode   => '0755',
}

file { '/tmp/lw6-web/index.html':
  ensure  => file,
  content => '<html><body><h1>Infrastructure as Code - Puppet</h1></body></html>',
  mode    => '0644',
  require => File['/tmp/lw6-web'],
}

file { '/tmp/lw6-web/service.conf':
  ensure  => file,
  content => "service_name=lw6-web\nmanaged_by=puppet\n",
  mode    => '0644',
  require => File['/tmp/lw6-web'],
}
