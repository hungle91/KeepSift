# Política de Privacidade do KeepSift

[English](en.md) · [Tiếng Việt](vi.md) · [简体中文](zh.md) · [繁體中文](zh_Hant_TW.md) · [日本語](ja.md) · [한국어](ko.md) · [Español](es.md) · [Français](fr.md) · [Deutsch](de.md) · **Português** · [Русский](ru.md) · [العربية](ar.md) · [हिन्दी](hi.md) · [Bahasa Indonesia](id.md) · [ไทย](th.md) · [Bahasa Melayu](ms.md) · [Italiano](it.md) · [Türkçe](tr.md) · [Polski](pl.md) · [Nederlands](nl.md)

Última atualização: 9 de dezembro de 2026

O KeepSift é um app para Android que mostra o que ocupa o armazenamento do seu celular, encontra fotos duplicadas e semelhantes e ajuda você a liberar espaço. Esta política explica quais dados o app trata, o que sai do seu celular e quais escolhas você tem. Esta é uma tradução da [versão em inglês](en.md). Em caso de divergência, prevalece a versão em inglês.

## Resumo

- Suas fotos, vídeos, arquivos de áudio e os hashes deles são analisados no seu celular e nunca são enviados para fora dele.
- Não há conta nem login. Não temos servidores próprios.
- Os dados só saem do seu celular por meio de serviços do Google: anúncios na versão gratuita, compras no Google Play e, somente se você ativar “Enviar dados anônimos”, estatísticas de uso e relatórios de falhas.
- Você pode desativar “Enviar dados anônimos” a qualquer momento em Configurações e mudar suas escolhas de anúncios em Configurações › “Opções de privacidade de anúncios”, quando essa opção aparecer.

## 1. Quem somos

O KeepSift é publicado pela Xocami Studio, nome comercial de Lê Viết Hùng, desenvolvedor individual sediado no Vietnã. Lê Viết Hùng é o controlador dos dados pessoais descritos nesta política (“nós”).

Contato: [support@xocami.com](mailto:support@xocami.com)

## 2. Dados que ficam no seu celular

### 2.1 Permissões

- **Fotos e vídeos.** Necessária para medir o espaço que ocupam, listar os vídeos por tamanho e encontrar fotos duplicadas e semelhantes. No Android 14 e posteriores, você pode permitir apenas as fotos selecionadas; nesse caso, o app trabalha só com elas. No Android 11 e 12, o app pede, em vez disso, acesso ao armazenamento, que usa apenas para arquivos de mídia.
- **Áudio.** Solicitada apenas quando você abre a categoria Áudio.
- **Notificações.** Solicitada apenas quando você toca no botão da tela de verificação, para mostrar o progresso da verificação.
- **Localização das fotos.** Solicitada apenas quando você abre a tela de compressão de fotos. O app a usa somente para copiar o local em que a foto foi tirada da foto original para a cópia comprimida. A localização fica no seu celular e nunca é enviada a lugar nenhum. É opcional: se você recusar, as cópias comprimidas ficam sem localização e a compressão continua funcionando.

O app lê arquivos apenas por meio da biblioteca de mídia do Android (MediaStore). Ele não pede acesso a todos os arquivos, à localização do seu dispositivo, aos seus contatos nem às suas contas.

### 2.2 O que o app armazena no seu celular

- Um índice das suas mídias: o ID na biblioteca de mídia, tipo, tamanho, largura e altura, datas, nome do álbum e da pasta e se um item é favorito ou captura de tela.
- Hashes das fotos (somas de verificação SHA-1 e hashes perceptuais), com valores de nitidez e brilho, usados para encontrar fotos duplicadas e semelhantes.
- Grupos de fotos duplicadas, a foto sugerida para manter e o motivo da sugestão.
- Histórico de limpeza: data, ação, número de itens e tamanho.
- Registros de compressão: de qual foto original veio cada cópia comprimida, para que o app não sugira uma foto original e a cópia dela como duplicadas e possa oferecer mover os originais para a lixeira. As cópias comprimidas são fotos comuns salvas em `Pictures/KeepSift/`; desinstalar o app não as exclui.
- Configurações: se você já viu a tela de boas-vindas, a chave “Enviar dados anônimos”, se o KeepSift Pro está desbloqueado, o idioma escolhido e as escolhas de consentimento guardadas pelo formulário de consentimento do Google.

Nada disso é enviado para nós nem para mais ninguém. O índice, os hashes, os grupos e o histórico de limpeza ficam fora do backup do Android. Se o backup estiver ativado no seu dispositivo, o Android pode fazer backup das configurações na sua Conta do Google, de acordo com os termos do Google.

### 2.3 Excluir arquivos

“Mover para a lixeira” move os arquivos para a lixeira do sistema Android, que os mantém por até 30 dias; lá eles continuam ocupando espaço. “Excluir de vez” exclui os arquivos permanentemente. As duas ações precisam da sua confirmação em uma caixa de diálogo do Android.

Desinstalar o app ou limpar o armazenamento dele nas configurações do Android exclui todos os dados que o app armazena no seu celular. Isso não exclui suas fotos, vídeos nem arquivos de áudio.

## 3. Dados que saem do seu celular

### 3.1 Anúncios na versão gratuita (Google AdMob)

A versão gratuita mostra anúncios de banner em algumas telas, como os resultados da verificação, e no máximo um anúncio em tela cheia por sessão depois que você termina uma limpeza. Os anúncios nunca aparecem enquanto uma verificação ou limpeza está em andamento. Com o KeepSift Pro, o app não carrega anúncios.

Para mostrar anúncios, o Google AdMob coleta dados do seu dispositivo: endereço IP (a partir do qual é possível inferir uma localização aproximada), ID de publicidade e ID do conjunto de apps, interações com anúncios e dados de diagnóstico e de falhas do software de anúncios. O Google usa esses dados para mostrar e medir anúncios, prevenir fraudes e, quando você permite, personalizar anúncios. O Google atua como controlador independente desses dados. Veja [como o Google usa as informações de apps que usam os serviços dele](https://policies.google.com/technologies/partner-sites).

Suas escolhas:

- **Espaço Econômico Europeu, Reino Unido e Suíça.** O formulário de consentimento do Google pede sua escolha antes que os anúncios usem seus dados. Se você não consentir, o Google pode mostrar anúncios limitados ou não personalizados. Você pode mudar sua escolha em Configurações › “Opções de privacidade de anúncios”.
- **Estados dos EUA com leis de privacidade.** O formulário do Google permite que você recuse a “venda” (sale) ou o “compartilhamento” (sharing) dos seus dados para anúncios personalizados. Abra-o em Configurações › “Opções de privacidade de anúncios”.
- **Em qualquer lugar.** Nas configurações do Android do seu celular, você pode excluir ou redefinir seu ID de publicidade, o que interrompe a personalização de anúncios com base nele.

O app só inicia o serviço de anúncios depois de verificar o status do seu consentimento.

### 3.2 Compras (Google Play)

O KeepSift Pro é vendido pelo Google Play. O Google processa o pagamento e os dados da sua Conta do Google de acordo com a [Política de Privacidade do Google](https://policies.google.com/privacy); nunca recebemos os dados do seu cartão de pagamento. O app pergunta ao Google Play, no seu celular, se você tem o Pro e salva a resposta no celular. O Google nos fornece informações limitadas do pedido, como número do pedido, data, preço e país, que usamos apenas para processar reembolsos e manter registros contábeis.

### 3.3 Estatísticas de uso e relatórios de falhas (Google Firebase), somente se você ativá-los

A chave “Enviar dados anônimos” vem desativada por padrão. Você pode ativá-la ou desativá-la na tela de boas-vindas e em Configurações. Enquanto ela estiver desativada, o app não envia estatísticas de uso nem relatórios de falhas.

Enquanto ela estiver ativada, o app envia:

- **Eventos de uso (Google Analytics for Firebase):** verificação iniciada e concluída (com número de itens e duração em faixas), número de grupos de duplicatas encontrados (em faixas), tamanho de uma seleção (em faixas), limpeza confirmada (ação e número de itens em faixas), restauração da lixeira, fotos comprimidas (nível de compressão, número de cópias e proporção de espaço economizado, em faixas), tela do KeepSift Pro aberta (de onde), compra concluída, anúncio exibido (tipo) e o idioma do app. O Analytics também registra eventos automáticos, como primeira abertura, início de sessão, atualização do app, compra no app e tempo de engajamento, com modelo do dispositivo, versão do Android, versão do app e país ou região.
- **Relatórios de falhas (Firebase Crashlytics):** o que deu errado no código, modelo do dispositivo, versão do Android, versão do app, memória e armazenamento livres e o horário da falha.

Os dois serviços usam IDs aleatórios criados para cada instalação do app. Os dados não são vinculados ao seu nome nem ao seu endereço de e-mail, mas, por causa desses IDs, são pseudonimizados, e não totalmente anônimos. O app nunca envia nomes de arquivos, caminhos de pastas, fotos, hashes, localização nem seu ID de publicidade por meio desses serviços.

O Google trata esses dados como nosso prestador de serviços. Desativamos as configurações do Google Analytics que permitiriam ao Google usar os dados para fins próprios e desativamos o Google signals. Desativar a chave interrompe o envio a partir desse momento.

### 3.4 E-mails que você nos envia

Se você nos enviar um e-mail, por exemplo com “Reportar erro de tradução” (que preenche o idioma e a versão do app), recebemos seu endereço de e-mail e o que você escrever. Usamos isso apenas para responder a você e corrigir problemas.

## 4. Bases legais (Espaço Econômico Europeu, Reino Unido e Suíça)

- **Consentimento:** estatísticas de uso e relatórios de falhas; anúncios personalizados e armazenamento ou leitura de dados de anúncios no seu dispositivo, pelo formulário de consentimento do Google. Você pode retirar o consentimento a qualquer momento, como descrito acima.
- **Interesses legítimos:** mostrar anúncios limitados ou não personalizados para financiar a versão gratuita, prevenir fraudes de anúncios e responder aos seus e-mails.
- **Contrato:** vender o KeepSift Pro e restaurar sua compra.
- **Obrigação legal:** manter registros contábeis das compras.

## 5. Quem recebe os dados

Não vendemos seus dados em troca de dinheiro. Os dados só saem do seu celular para o Google, para as finalidades da seção 3: o Google AdMob e o Google Play como controladores independentes, e o Google Firebase como nosso prestador de serviços. Podemos divulgar dados se a lei exigir.

## 6. Transferências internacionais

O Google trata dados em servidores nos Estados Unidos e em outros países. Quando a lei exige, essas transferências se baseiam em salvaguardas como cláusulas contratuais-padrão. Os e-mails que você nos envia são tratados no Vietnã.

## 7. Por quanto tempo os dados são mantidos

| Dados | Mantidos |
|---|---|
| Dados no seu celular (seção 2) | Até você excluí-los, limpar o armazenamento do app ou desinstalar o app |
| Eventos de uso (Analytics) | 2 meses; relatórios resumidos sem IDs podem ser mantidos por mais tempo |
| Relatórios de falhas (Crashlytics) | 90 dias |
| Dados de anúncios (AdMob) | De acordo com as políticas do Google |
| Informações do pedido | Pelo tempo exigido pela legislação contábil e tributária |
| E-mails | Pelo tempo necessário para atender à sua solicitação |

## 8. Seus direitos

Dependendo de onde você mora, você pode ter o direito de acessar, corrigir ou excluir seus dados pessoais, de restringir o tratamento deles ou de se opor a ele, à portabilidade dos dados e de retirar o consentimento. Para exercer esses direitos, envie um e-mail para nós.

Como o app não tem conta, quase não guardamos nada que identifique você, e talvez não consigamos encontrar os dados relacionados a você nos serviços do Google. Os controles que funcionam na hora estão no seu celular: a chave “Enviar dados anônimos”, “Opções de privacidade de anúncios”, as configurações do ID de publicidade do Android e a desinstalação do app.

Respondemos dentro do prazo definido pela lei aplicável.

### Espaço Econômico Europeu, Reino Unido e Suíça

Você também tem o direito de apresentar uma reclamação à sua autoridade de proteção de dados.

### Estados dos EUA com leis de privacidade

Residentes da Califórnia e de outros estados com leis de privacidade podem ter o direito de saber quais informações pessoais são coletadas, de excluí-las e corrigi-las e de recusar a “venda”, o “compartilhamento” ou o uso delas para publicidade direcionada (targeted advertising). Não vendemos informações pessoais em troca de dinheiro, mas os anúncios personalizados da versão gratuita podem ser considerados “venda”, “compartilhamento” ou publicidade direcionada segundo essas leis. Para recusar, use Configurações › “Opções de privacidade de anúncios”, quando essa opção aparecer, ou exclua seu ID de publicidade nas configurações do Android. Você não receberá tratamento diferente por exercer esses direitos. Você pode recorrer a um agente autorizado.

Nos últimos 12 meses, as categorias de informações pessoais coletadas pelo app foram: identificadores (ID de publicidade, ID do conjunto de apps, IDs de instalação, endereço IP); atividade na internet ou em outras redes (interações com o app e com os anúncios); localização aproximada (a partir do endereço IP); e informações comerciais (compra do KeepSift Pro). Elas vêm do seu dispositivo e do Google Play, para as finalidades da seção 3. Não vendemos nem compartilhamos conscientemente informações pessoais de menores de 16 anos.

### Vietnã

De acordo com a Lei de Proteção de Dados Pessoais nº 91/2025/QH15 e o Decreto nº 356/2025/ND-CP, você tem o direito de ser informado, de dar e retirar o consentimento, de acessar, corrigir e excluir seus dados, de restringir o tratamento e de se opor a ele, e de reclamar e buscar reparação.

### Outros países

Você pode ter direitos segundo a lei local. Envie um e-mail para nós, e vamos ajudar.

## 9. Crianças

O KeepSift não se destina a crianças. Não coletamos conscientemente dados pessoais de crianças menores de 13 anos (menores de 16 no Espaço Econômico Europeu). Se você acredita que uma criança nos enviou dados, envie um e-mail para nós, e vamos excluí-los.

## 10. Segurança

A análise das fotos é feita no seu celular, dentro do ambiente isolado de apps do Android. Os dados enviados ao Google trafegam por conexões criptografadas. Não temos servidores próprios que possam ser invadidos. Nenhum sistema é perfeitamente seguro, mas mantemos os dados que saem do seu celular no mínimo descrito aqui.

## 11. Alterações nesta política

Quando alterarmos esta política, publicaremos a nova versão no mesmo endereço com uma nova data. Se uma alteração exigir seu novo consentimento, por exemplo porque o app passaria a coletar um novo tipo de dado, o app pedirá seu consentimento antes de coletá-lo.

## 12. Contato

Dúvidas ou solicitações: [support@xocami.com](mailto:support@xocami.com)

Veja também os [Termos de Uso](../terms-of-use/pt.md).
