<!-- SPDX-License-Identifier: GPL-2.0-only | Copyright (C) 2026 Roger Luft <https://github.com/RLuf> | https://github.com/RLuf/hackintosh-radeon-610m -->
<div align="center">

# Hackintosh Radeon 610M — Driver Metal para macOS

**AMD Mendocino · macOS Sequoia e Tahoe · Ryzen 7520U/7320U**

[![macOS Sequoia 15.8.1 and 15.8.5](https://img.shields.io/badge/macOS-Sequoia%2015.8.1%20%C2%B7%2015.8.5-000000?style=flat-square&logo=apple&logoColor=white)](https://github.com/RLuf/hackintosh-radeon-610m)
[![macOS Tahoe 26.7.5 — official stable release](https://img.shields.io/badge/macOS-Tahoe%2026.7.5%20%C2%B7%20Stable-2ea043?style=flat-square&logo=apple&logoColor=white)](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0065)

**Homologado por Roger Luft, autor do porte da Radeon 610M, no Lenovo IdeaPad 1 82X5: macOS Sequoia 15.8.1 (24H32) e 15.8.5 (24H350), e macOS Tahoe 26.7.5 (25G450).**

**Lançamento oficial do projeto: macOS Tahoe 26 agora estável a partir da [`v0065`](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0065), com Metal, som e brilho da tela. [Como configurar](docs/INSTALL.md#macos-tahoe-26) (em inglês).**

**[Instalar](#instalação) · [Baixar](https://github.com/RLuf/hackintosh-radeon-610m/releases/latest) · [Testes](#testes) · [Vídeos](#vídeos) · [Problemas comuns](#problemas-comuns-no-hackintosh)**

[English](README.md) · **Português (Brasil)**

</div>

---

## A Radeon 610M funciona no macOS?

**Sim, desde 26 de novembro de 2026.** Este driver para Hackintosh dá à **AMD Radeon 610M** aceleração gráfica com Metal no **macOS Sequoia** e, a partir da `v0065`, no **macOS Tahoe 26**, em notebooks com **Ryzen 5 7520U** e, a partir da `v0043`, com **Ryzen 3 7320U**. Para instalar, veja a [Instalação](#instalação), logo abaixo.

### Versões compatíveis do macOS

| macOS | Versões e builds verificados | Release do projeto | Situação |
|---|---|---|---|
| **Sequoia 15** | 15.8.1 (24H32), 15.8.3 (24H241), 15.8.4 (24H326), 15.8.5 (24H350) | [v0065](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0065) | ✅ Estável |
| **Tahoe 26** | **26.7.5 (25G450)** | **[v0065](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0065)** | ✅ Suporte oficial estável na máquina de referência |

Notebooks em que ele já rodou:

| Notebook | Processador | macOS | Fonte |
|---|---|---|---|
| **Lenovo IdeaPad 1 82X5** | Ryzen 5 7520U | Sequoia 15.8.1 e 15.8.5, Tahoe 26.7.5 | Máquina de referência do porte |
| **HP 14-em0021la** | Ryzen 5 7520U | Sequoia 15.8.3 | [Issue 1](https://github.com/RLuf/hackintosh-radeon-610m/issues/1) |
| **Acer Aspire 3 A315-24P** | Ryzen 5 7520U | Sequoia | [Issue 27](https://github.com/RLuf/hackintosh-radeon-610m/issues/27) |
| **Asus Vivobook Go 14 E1404FA** | Ryzen 3 7320U | Sequoia 15.8.3 | [Issue 3](https://github.com/RLuf/hackintosh-radeon-610m/issues/3) |
| **HP 15 (8DC9)** | Ryzen 3 7320U | Sequoia 15.8.4 | [Issue 6](https://github.com/RLuf/hackintosh-radeon-610m/issues/6) |

---

## Instalação

Um instalador faz o trabalho: detecta a GPU, monta a BIOS de vídeo, copia o kext, edita o `config.plist` e guarda uma cópia da EFI. Os comandos são os mesmos em todos os notebooks da tabela acima. Comece pela linha que descreve o seu computador:

| Seu computador hoje | O que fazer |
|---|---|
| **Ainda sem macOS** (só Linux ou Windows) | Comece pelo [**fzmacinstall**](https://github.com/RLuf/fzmacinstall): a partir do Linux, ele prepara um disco com o recovery da Apple e uma EFI do OpenCore gerada para o seu hardware. Com o macOS instalado, volte aqui para o driver de vídeo. Ainda no Linux, guarde em um pendrive a tabela da BIOS de vídeo deste computador, porque o instalador do driver precisa dela quando o macOS não a publica: `sudo cat /sys/firmware/acpi/tables/VFCT > VFCT.bin` |
| **O macOS Sequoia ou o Tahoe já inicia pelo OpenCore** | Instale o driver com os três passos abaixo. |
| **Já tem uma versão mais antiga deste driver** | Baixe a release mais recente e siga os mesmos três passos. |

### Instale o driver em três passos

1. Baixe o `Radeon610M-<versão>.zip` da [release mais recente](https://github.com/RLuf/hackintosh-radeon-610m/releases/latest) e descompacte. Tenha um pendrive que inicie o macOS sem este driver.
2. No Terminal, entre na pasta `installer` que vem dentro dele e rode a conferência, que não grava nada, e depois a instalação:

   ```bash
   cd installer
   bash install-610m.sh            # só confere, não grava nada
   bash install-610m.sh --apply    # instala (com cópia de segurança)
   ```

3. Reinicie e entre na sua conta. Cerca de um minuto depois, um relatório abre na tela dizendo se o driver subiu.

Para voltar à EFI de antes do driver: `bash install-610m.sh --undo`. No Ryzen 5 7520U, `bash install-610m.sh --power --apply` instala também o módulo de energia da CPU. `bash install-610m.sh --brightness --apply` instala também o controle de brilho da tela interna. No macOS Tahoe o instalador acrescenta sozinho o boot-arg que o macOS 26 pede; o som e o resto da configuração do Tahoe estão em [macOS Tahoe 26](docs/INSTALL.md#macos-tahoe-26) (em inglês).

Cada passo explicado, com os requisitos e os problemas comuns: **[guia passo a passo](docs/INSTALL.md)** (em inglês).

**Que arquivo vai em que lugar?** A pasta EFI do OpenCore da máquina de referência, arquivo por arquivo, com a função de cada um: **[estrutura da EFI](docs/tree.md)** (em inglês).

Cinco recursos são opcionais e vêm desligados. Cada um é ligado por um boot-arg:

| Boot-arg | O que faz | Desde |
|---|---|---|
| `-rmbvcn` | Vídeo H.264 e HEVC por hardware | `v0053`, automático a partir da `v0058` |
| `-rmbvblsync` | Relógio de quadros no retraço vertical da tela, medido em 60,00 por segundo | `v0054` |
| `-rmbsensors` | Temperatura e clocks da GPU no I/O Registry | `v0056` |
| `-rmbdither` | Degradês lisos em telas de 6 bits por cor | `v0064` |
| `-rmbgopbl` | Controle de brilho da tela interna, junto com o `SSDT-PNLF-FZ.aml` (opção `--brightness` do instalador) | `v0065` |

> [!WARNING]
> **Driver no nível do kernel.** Tenha sempre uma entrada limpa do OpenCore ou um pendrive de inicialização antes de instalar ou atualizar.

---

## Testes

Depois de reiniciar, confira o vídeo com o **Hackintosh Video Tools**, o programa de testes da pasta [`tests/`](tests/): 20 testes automáticos de Metal, tela, OpenGL, OpenCL e vídeo H.264/HEVC por hardware, além de testes de carga e gráficos ao vivo de memória, uso, temperatura e energia. Ele não muda nada no sistema.

1. [Baixe o `.dmg`](https://github.com/RLuf/hackintosh-radeon-610m/raw/main/tests/HackintoshVideoTools-0.1.3.dmg), abra e arraste o aplicativo para Aplicativos.
2. Na primeira vez, libere em Ajustes do Sistema > Privacidade e Segurança > "Abrir Mesmo Assim".
3. Aperte "Run all tests". "Save report" grava um relatório que pode ser anexado a uma [issue](https://github.com/RLuf/hackintosh-radeon-610m/issues).

No Lenovo 82X5, 20 de 20 testes passam com `-rmbvcn` e `-rmbsensors`. O que cada teste faz: **[tests/README.md](tests/README.md)** (em inglês).

---

## Visão geral

Em **26 de novembro de 2026**, a renderização 3D com **Metal** e a **tela composta pela GPU** rodaram pela primeira vez, direto no hardware, na **AMD Radeon 610M (`1002:1506`)** de um **Lenovo IdeaPad 1 82X5 (Ryzen 5 7520U)** com **macOS Sequoia 15.8.1**.

O macOS não traz suporte à AMD Mendocino (`GC 10.3.7`), e os projetos da comunidade para APUs AMD, como o NootedRed (Vega) e o Radeonized (680M), não atendem a 610M.

Este projeto aplica uma **série de 63 patches** sobre o **RembrandtGfx**, um plugin do [Lilu](https://github.com/acidanthera/Lilu), para adaptar em tempo de execução os drivers da Apple para a **Navi 23** à Radeon 610M.

### O que foi medido

| Medida | Resultado |
|---|---|
| **3D e computação** | **324,2 GFLOPS** (`metal-bench`, FP32), papéis de parede animados *Sequoia* e *Macintosh*, OpenGL 3D |
| **Clock da GPU** | de **400 a 533 MHz** em repouso até **1900 MHz** sob carga |
| **Uso de CPU do `WindowServer`** | de cerca de **49%** (por software) para cerca de **3%** (pela GPU) |
| **Vídeo por hardware** (`-rmbvcn`) | H.264 e HEVC: decodificação a 632,6 e 551,7 quadros por segundo, codificação a 187,4 e 155,8 |
| **Jogo em OpenGL 4.1** | SuperTuxKart 1.5 de 115,7 a 118,2 quadros por segundo |

### Vídeos

Os vídeos saem no YouTube um por dia, às 14h de Brasília, de 30/12/2026 a 08/01/2027; cada link abre na data ao lado dele. Os arquivos deste repositório já podem ser vistos.

| Vídeo | Inglês | Português |
|---|---|---|
| A Radeon 610M rodando o macOS Sequoia com Metal | [Inglês](video/radeon610m-short-en.mp4) (0:27) · [YouTube](https://youtu.be/EOn1XQW1IRE) (30/12) | [Português](video/radeon610m-short-pt.mp4) (0:33) · [YouTube](https://youtu.be/Hb7uQPYvV4E) (04/01) |
| Hackintosh Video Tools: 20 testes reais de aceleração, 20 de 20 | [Inglês](video/radeon610m-video-tools-en.mp4) (0:57) · [YouTube](https://youtu.be/a0pvUhB5Ehg) (31/12) | [Português](video/radeon610m-video-tools-pt.mp4) (1:08) · [YouTube](https://youtu.be/5_0WXcPeTbA) (05/01) |
| O relógio de quadros, de 61,75 para 60,00 | [Inglês](video/radeon610m-frameclock-en.mp4) (0:25) · [YouTube](https://youtu.be/8wR76L7j8Bs) (01/01) | [Português](video/radeon610m-frameclock-pt.mp4) (0:26) · [YouTube](https://youtu.be/2Z6n2aF-hHA) (06/01) |
| SuperTuxKart pelo Metal, com a leitura da GPU ao vivo | [Inglês](video/radeon610m-game-metal-en.mp4) (0:50) · [YouTube](https://youtu.be/YG0GO4m4ThA) (02/01) | [Português](video/radeon610m-game-metal-pt.mp4) (0:59) · [YouTube](https://youtu.be/92-OYA539lI) (07/01) |
| Cinco coisas que param a instalação, e o que resolveu cada uma | [Inglês](video/radeon610m-install-troubleshooting-en.mp4) (1:34) · [YouTube](https://youtu.be/sQi3ojADHBY) (03/01) | [Português](video/radeon610m-install-troubleshooting-pt.mp4) (1:43) · [YouTube](https://youtu.be/AcYzOSucDp0) (08/01) |

---

## Problemas comuns no Hackintosh

| Sintoma | O que fazer |
|---|---|
| **`PKDownloadError error 8`** na contagem do instalador do macOS | Comece a instalação de novo e não toque no mouse, no trackpad nem no teclado até reiniciar. [Detalhes](docs/TROUBLESHOOTING.md#pkdownloaderror-error-8-while-installing-macos) |
| **O instalador do macOS para** depois das 5 a 10 primeiras linhas do primeiro boot | Espere: o boot continua sozinho. [Detalhes](docs/TROUBLESHOOTING.md#macos-installer-freezes-after-the-first-lines-of-the-first-boot) |
| **Tela da Conta Apple** na configuração | Pule, sem entrar nem criar conta. [Detalhes](docs/TROUBLESHOOTING.md#skip-the-apple-account-during-the-macos-setup) |
| **Fundo da mesa branco** depois da instalação | O papel de parede animado precisa de aceleração gráfica: instale o [driver da Radeon 610M](docs/INSTALL.md). [Detalhes](docs/TROUBLESHOOTING.md#white-desktop-background-after-installing-macos-sequoia) |
| **`VFCT table: NOT published by macOS`** no instalador do driver | Copie a tabela pelo Linux no mesmo computador (`/sys/firmware/acpi/tables/VFCT`) e informe com `--vfct`. [Detalhes](docs/TROUBLESHOOTING.md#vfct-table-not-published-by-macos-in-the-driver-installer) |
| **O menu do OpenCore espera uma tecla** em todo boot | Ponha `5` em `Misc` > `Boot` > `Timeout` no `config.plist`. [Detalhes](docs/TROUBLESHOOTING.md#opencore-menu-waits-for-a-key-forever) |
| **Ícones embaralhados** no Ryzen 3 7320U | Instale a `v0052` ou mais nova. [Issue 8](https://github.com/RLuf/hackintosh-radeon-610m/issues/8) |
| **Jogo em OpenGL trava a tela** (até a `v0056`) | Instale a `v0057` ou mais nova. [Detalhes](docs/TROUBLESHOOTING.md#a-game-using-opengl-freezes-the-screen) |
| **A tela trava sob carga pesada** (até a `v0059`) | Instale a `v0060` ou mais nova. [Detalhes](docs/TROUBLESHOOTING.md#the-screen-freezes-under-heavy-load) |
| **Degradê cinza em 3 ou 4 faixas** em tela de 6 bits | Instale a `v0064` ou mais nova e acrescente `-rmbdither` aos boot-args. [Detalhes](docs/TROUBLESHOOTING.md#gray-gradients-show-in-bands) |
| **Sem aceleração gráfica no macOS Tahoe 26** (até a `v0064`) | Instale a `v0065` ou mais nova: o instalador acrescenta o boot-arg que o macOS 26 pede. [Detalhes](docs/TROUBLESHOOTING.md#no-graphics-acceleration-on-macos-tahoe-26) |
| **Sem som no macOS Tahoe 26** | O macOS 26 não traz o `AppleHDA`: acrescente o `SimpleHDA.kext` depois do `AppleALC.kext`. [Detalhes](docs/TROUBLESHOOTING.md#no-sound-on-macos-tahoe-26) |
| **Sem controle de brilho** na tela interna | Instale a `v0065` ou mais nova com `--brightness`. [Detalhes](docs/TROUBLESHOOTING.md#no-brightness-control-for-the-internal-panel) |

Guia completo, em inglês: **[Hackintosh troubleshooting](docs/TROUBLESHOOTING.md)**. Instalação do driver comando a comando: **[Installing the driver by hand](docs/MANUAL-INSTALL.md)**.

---

## Mais informações

A parte técnica (arquitetura, patches, etapas e mapa do repositório) está no [README em inglês](README.md) e no [CHANGELOG](CHANGELOG.md). Rodou no seu notebook ou encontrou um problema? Abra uma [issue](https://github.com/RLuf/hackintosh-radeon-610m/issues), em português ou em inglês.

## Autoria e licença

Porte da Radeon 610M: **Roger Luft** ([@RLuf](https://github.com/RLuf) · [GitHub Sponsors](https://github.com/sponsors/RLuf)). Origens e avisos de licença de todos os componentes: [`CREDITS.md`](CREDITS.md) e [`AUTHORS.md`](AUTHORS.md). Para citar o projeto: [`CITATION.cff`](CITATION.cff). DOI de todas as versões: [10.5281/zenodo.25740290](https://doi.org/10.5281/zenodo.25740290).

Copyright (C) 2026 Roger Luft. Licença [GPL-2.0](LICENSE): cópias, forks e reempacotamentos mantêm os avisos de autoria, a licença e os créditos.

---

And give Raycast a try! Raycast Pro — exclusive promo link: **[FREE TRIAL](https://www.raycast.com/pricing?via=rlpromo&plan=pro&subscription_interval=month#pricing)** — subscriptions through this link help sustain the project's development and technical support.

<a href="https://www.raycast.com/pricing?via=rlpromo&plan=pro_plus&subscription_interval=year#pricing"><img src="https://fz1sd71lwhbqy6sh.public.blob.vercel-storage.com/press/images/logo/raycast-appicon.png?download=1" width="48" height="48" alt="Raycast"></a>
