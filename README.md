# SEL0337 – Prática 5: serviço systemd na Raspberry Pi

Pedro Lunardi Poppi - nº USP 10753847

## Funcionamento

O projeto faz um LED ligado à GPIO18 da Raspberry Pi piscar desde o *boot*, sem login e sem nenhum comando no terminal. Para isso, o programa `blink.py` foi colocado à disposição do **systemd** pelo *unit file* `blink.service`.

| Arquivo | Função |
| --- | --- |
| `blink.py` | Liga e desliga o LED da GPIO18 a cada 0,5 s, com a biblioteca gpiozero. |
| `blink.service` | *Unit file* do serviço. O `ExecStart` chama o Python para rodar o `blink.py`, e o `ExecStop` roda o `blink_off.py` quando o serviço é parado. |
| `blink_off.py` | Registra no log do serviço que ele foi parado. |
| `blink.sh` | Primeira versão do *blink*, em bash, com acesso à GPIO por `/sys/class/gpio`. |

Os programas ficam em `/home/sel/pratica5`, e o serviço é instalado e controlado assim:

```bash
sudo cp blink.service /lib/systemd/system/
sudo systemctl start blink     # inicia o serviço e o LED começa a piscar
sudo systemctl stop blink      # para o serviço
sudo systemctl enable blink    # o serviço passa a iniciar em todo boot
```

## Conceitos envolvidos

- **Boot da Raspberry Pi:** a GPU do SoC executa em sequência os *bootloaders* (`bootcode.bin` e `start.elf`), que carregam o kernel Linux. O kernel monta o sistema de arquivos (*rootfs*) e inicia o systemd.
- **systemd:** é o *init system* do Raspberry Pi OS. Ele inicia e gerencia os serviços do sistema, cada um descrito por um *unit file* (`.service`) em `/lib/systemd/system`.
- ***Unit file*:** tem três blocos: `[Unit]` (descrição e dependências), `[Service]` (o que executar ao iniciar e ao parar) e `[Install]` (em que momento da inicialização o serviço entra).
- **systemctl:** comando de terminal que controla o systemd (`start`, `stop`, `enable`, `disable` e `status`).

## Montagem

LED em série com um resistor, ligado à GPIO18 e ao GND da Raspberry Pi.

<img src="montagem.jpeg" alt="Montagem prática: Raspberry Pi ligada à protoboard, com o LED aceso" width="480">
