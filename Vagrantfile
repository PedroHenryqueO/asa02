Vagrant.configure("2") do |config|
  config.vm.box = "debian/bookworm64"
  config.vm.hostname = "pedro.henryque"
  config.vm.network "private_network", ip: "192.168.56.120"
  config.ssh.insert_key = false
  config.vm.synced_folder ".", "/vagrant", disabled: true

  config.vm.provider "virtualbox" do |vb|
    vb.memory = 1024
    vb.check_guest_additions = false
  end

  config.vm.provision "file", source: "playbook_ansible.yml", destination: "/home/vagrant/playbook_ansible.yml"
  config.vm.provision "file", source: "docker-compose.yml", destination: "/home/vagrant/docker-compose.yml"

  config.vm.provision "ansible_local" do |ansible|
    ansible.provisioning_path = "/home/vagrant"
    ansible.playbook = "playbook_ansible.yml"
  end
end
