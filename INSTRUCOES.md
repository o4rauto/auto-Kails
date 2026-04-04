# Instruções de Uso — auto-Kails

## O que é isso?

O **auto-Kails** instala ferramentas de segurança do Kali Linux no Tails OS
sem precisar substituir o sistema operacional.

---

## Passo 1 — Prepare o Tails antes de iniciar

Na tela de boas-vindas do Tails **(Tails Greeter)**:

1. Clique em **"+"**
2. Selecione **"Senha de administração"**
3. Defina uma senha (ex: `tails123`)
4. Clique em **Iniciar Tails**

> Sem esse passo o `sudo` não funciona e a instalação falha.

---

## Passo 2 — Abra um terminal

No Tails, vá em **Aplicativos → Utilitários → Terminal**.

---

## Passo 3 — Execute o instalador

Cole o comando abaixo no terminal e pressione Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/o4rauto/auto-Kails/main/install.sh -o /tmp/kails.sh && sudo bash /tmp/kails.sh
```

Digite a senha de administração quando solicitado.

A instalação pode demorar alguns minutos dependendo da sua conexão.

---

## Passo 4 — Use as ferramentas

Após a instalação, as ferramentas ficam disponíveis direto no terminal:

| Ferramenta   | Para que serve                        | Exemplo de uso                          |
|--------------|---------------------------------------|-----------------------------------------|
| `nmap`       | Escanear redes e portas               | `nmap -sV 192.168.1.1`                  |
| `sqlmap`     | Detectar injeção SQL                  | `sqlmap -u "http://alvo.com/?id=1"`     |
| `nikto`      | Scan de vulnerabilidades web          | `nikto -h http://alvo.com`              |
| `hydra`      | Força bruta em senhas                 | `hydra -l admin -P senhas.txt ssh://alvo` |
| `john`       | Quebrar hashes de senha               | `john --wordlist=lista.txt hash.txt`    |
| `aircrack-ng`| Auditoria de redes Wi-Fi              | `aircrack-ng -w lista.txt captura.cap`  |

Para listar todos os programas instalados:

```bash
dpkg -L kali-tools-top10 | grep /usr/bin
```

---

## Passo 5 (opcional) — Persistir as ferramentas entre reinicializações

Por padrão o Tails apaga tudo ao reiniciar. Para manter as ferramentas:

1. Vá em **Aplicativos → Tails → Armazenamento Persistente**
2. Ative a opção **"Pacotes APT adicionais"**
3. Reinicie o Tails com o armazenamento persistente desbloqueado
4. Execute o instalador novamente (Passo 3)

Na próxima inicialização as ferramentas já estarão disponíveis sem
precisar baixar novamente.

---

## Instalar um conjunto diferente de ferramentas

O padrão é `kali-tools-top10`. Para mudar, use a variável `KALI_TOOLS`:

```bash
curl -fsSL https://raw.githubusercontent.com/o4rauto/auto-Kails/main/install.sh -o /tmp/kails.sh && KALI_TOOLS="kali-tools-wireless" sudo -E bash /tmp/kails.sh
```

### Conjuntos disponíveis

| Valor de `KALI_TOOLS`     | Ferramentas incluídas                     |
|---------------------------|-------------------------------------------|
| `kali-tools-top10`        | Top 10 do Kali (padrão)                   |
| `kali-tools-passwords`    | Quebra de senhas: hashcat, john, crunch   |
| `kali-tools-wireless`     | Wi-Fi: aircrack-ng, kismet, reaver        |
| `kali-tools-web`          | Web: burpsuite, nikto, sqlmap, wfuzz      |
| `kali-tools-exploitation` | Exploração: metasploit-framework          |
| `kali-linux-default`      | Instalação completa padrão do Kali        |

---

## Problemas comuns

| Erro                                              | Solução                                              |
|---------------------------------------------------|------------------------------------------------------|
| `Sorry, user amnesia is not allowed to execute`   | Defina a senha de administrador no Tails Greeter     |
| `curl: (22) ... 404`                              | Verifique sua conexão com a internet                 |
| `Unable to fetch some archives`                   | Repositório do Kali temporariamente indisponível, tente novamente |
| Ferramentas somem após reiniciar                  | Ative o Armazenamento Persistente (Passo 5)          |
