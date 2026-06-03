# Laboratorio Terraform com Docker

Este projeto e um exemplo inicial para estudar Terraform localmente.

Ele cria:

- Um arquivo `hello.txt` com uma mensagem simples.
- Um container Docker com `nginx`, acessivel pelo navegador.

## Pre-requisitos

Instale antes de rodar:

- Terraform
- Docker Desktop

Depois de instalar, confirme no terminal:

```powershell
terraform version
docker version
```

Tambem deixe o Docker Desktop aberto antes de executar o Terraform.

## Arquivo principal

Toda a configuracao esta no arquivo `main.tf`.

Principais blocos:

- `terraform`: define os providers usados no projeto.
- `provider "docker"`: configura a conexao com o Docker local no Windows.
- `variable`: define valores que podem ser alterados sem mudar o codigo principal.
- `resource`: cria recursos, como arquivo local, imagem Docker e container Docker.
- `output`: mostra informacoes importantes depois do `apply`.

## Como executar

Inicialize o projeto:

```powershell
terraform init
```

Veja o que sera criado:

```powershell
terraform plan
```

Crie os recursos:

```powershell
terraform apply
```

Quando o Terraform pedir confirmacao, digite:

```txt
yes
```

Depois do `apply`, acesse:

```txt
http://localhost:8080
```

## Alterando variaveis

Trocar o texto do arquivo `hello.txt`:

```powershell
terraform apply -var="teste=Murilo"
```

Trocar o nome do container:

```powershell
terraform apply -var="container_name=meu-nginx"
```

Trocar a porta externa:

```powershell
terraform apply -var="porta_externa=8081"
```

Nesse caso, acesse:

```txt
http://localhost:8081
```

## Ver outputs

Depois de aplicar, veja os outputs:

```powershell
terraform output
```

## Destruir os recursos

Para apagar o arquivo e o container criados pelo Terraform:

```powershell
terraform destroy
```

Confirme com:

```txt
yes
```

## Usando Ansible

O Ansible entra depois do `terraform apply` para trocar a pagina padrao do `nginx` por uma pagina do proprio projeto.

Os arquivos criados ficam em `ansible/`:

- `ansible/inventory.ini`
- `ansible/site.yml`
- `ansible/requirements.yml`
- `ansible/files/index.html`

Como o Ansible nao roda nativamente no Windows como control node, execute os comandos em WSL ou em uma maquina Linux.

Instale a collection usada pelo playbook:

```powershell
cd ansible
ansible-galaxy collection install -r requirements.yml
```

Depois rode o playbook:

```powershell
ansible-playbook -i inventory.ini site.yml
```

Se voce alterar o nome do container no Terraform, passe o mesmo valor para o Ansible:

```powershell
ansible-playbook -i inventory.ini site.yml -e "container_name=meu-nginx"
```

## Observacoes

Este exemplo cria um container Docker, nao uma maquina virtual completa.

Para estudar Terraform, isso ja ajuda bastante porque voce pratica os conceitos principais:

- providers
- resources
- variables
- outputs
- state
- plan/apply/destroy
