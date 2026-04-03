# auto-Kails

Instala ferramentas do Kali Linux no Tails OS com **uma linha**.

## Uso

Abra um terminal no Tails e execute:

```bash
curl -fsSL https://raw.githubusercontent.com/o4rauto/auto-Kails/main/install.sh | sudo bash
```

Por padrão instala o pacote `kali-tools-top10`. Para escolher outro conjunto:

```bash
KALI_TOOLS="kali-tools-passwords kali-tools-wireless" curl -fsSL https://raw.githubusercontent.com/o4rauto/auto-Kails/main/install.sh | sudo bash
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

## Notas

- As instalações **não persistem** após reiniciar o Tails a menos que o
  [Armazenamento Persistente](https://tails.boum.org/doc/persistent_storage/)
  esteja configurado com APT habilitado.
- Requer conexão com a internet (idealmente via Tor já ativo no Tails).
