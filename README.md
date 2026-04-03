# auto-Kails

Instala ferramentas do Kali Linux no Tails OS com **uma linha**.

## Pré-requisito: senha de administrador

No Tails Greeter (tela de boas-vindas ao iniciar o Tails), clique em
**"+"** → **Senha de administração** e defina uma senha. Sem isso o
`sudo` não funciona.

## Uso

Abra um terminal no Tails e execute:

```bash
curl -fsSL https://raw.githubusercontent.com/o4rauto/auto-Kails/main/install.sh -o /tmp/kails.sh && sudo bash /tmp/kails.sh
```

Para escolher um conjunto de ferramentas diferente do padrão (`kali-tools-top10`):

```bash
curl -fsSL https://raw.githubusercontent.com/o4rauto/auto-Kails/main/install.sh -o /tmp/kails.sh && KALI_TOOLS="kali-tools-wireless" sudo -E bash /tmp/kails.sh
```

## Pacotes disponíveis (exemplos)

| Variável `KALI_TOOLS`       | Conteúdo                              |
|-----------------------------|---------------------------------------|
| `kali-tools-top10`          | Top 10 ferramentas (padrão)           |
| `kali-tools-passwords`      | Quebra de senhas (hashcat, john…)     |
| `kali-tools-wireless`       | Wi-Fi (aircrack-ng, kismet…)          |
| `kali-tools-web`            | Web pentest (burpsuite, nikto…)       |
| `kali-tools-exploitation`   | Exploração (metasploit-framework…)    |
| `kali-linux-default`        | Instalação completa padrão do Kali    |

## Por que não `curl ... | sudo bash`?

O Tails bloqueia `sudo bash` quando o stdin não é um terminal (como
acontece quando se usa pipe). Salvar o arquivo em `/tmp` primeiro e
depois executar com `sudo bash /tmp/kails.sh` contorna essa restrição.

## Notas

- As instalações **não persistem** após reiniciar o Tails a menos que o
  [Armazenamento Persistente](https://tails.boum.org/doc/persistent_storage/)
  esteja configurado com APT habilitado.
- Requer conexão com a internet (idealmente via Tor já ativo no Tails).
