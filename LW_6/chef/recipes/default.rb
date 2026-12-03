directory '/tmp/lw6-web' do
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end

file '/tmp/lw6-web/index.html' do
  content '<html><body><h1>Infrastructure as Code - Chef</h1></body></html>'
  mode '0644'
  action :create
end

file '/tmp/lw6-web/service.conf' do
  content "service_name=lw6-web\nmanaged_by=chef\n"
  mode '0644'
  action :create
end
