yum install -y sendmail git
ssh-keygen -t rsa
ssh-copy-id root@172.31.47.95
vi /etc/ssh/sshd_config
systemctl restart sshd
ssh-copy-id root@172.31.47.95
cat ~/.ssh/id_rsa.pub
ssh-copy-id root@172.31.47.95
ssh -i ~/.ssh/id_rsa root@172.31.47.95
