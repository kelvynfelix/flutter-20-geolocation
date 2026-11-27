# kGPS-Locator — Base da atividade

Atividade Flutter 20 do Prof. KGe, concluída até a etapa 5 do PDF de 29 páginas.

## Funcionalidades

- Bússola com heading do sensor; latitude, longitude e altitude do GPS.
- Cadastro com nome obrigatório e coordenadas automáticas do GPS.
- Cadastro bloqueado sem posição; cancelar mantém a lista.
- Toque longo seleciona o waypoint; STOP encerra a navegação.
- Distância real em linha reta e azimute geográfico atualizados pelo GPS.
- Metros ou quilômetros; azimute normalizado entre 0° e 360°.
- Exclusão por deslizamento; excluir o ponto ativo encerra a navegação.
- Rolagem para telas menores.

Os pontos permanecem somente na memória durante a sessão, conforme a aula.
A seta de navegação na bússola pertence à aula seguinte (página 29).

## Executar

Use Flutter 3.50.0/Dart 3.14.0 ou versão compatível com pubspec.yaml.
Configure Android SDK e JDK pelo Android Studio. Para iOS, use macOS com Xcode.
Na raiz do projeto, execute:

```sh
flutter pub get
flutter devices
flutter run
```

No Windows, habilite o Modo Desenvolvedor se solicitado pelos plugins.
Conceda localização precisa durante o uso. As permissões Android e a justificativa
iOS já estão incluídas. O Flutter gera local.properties com os caminhos da máquina.
Use um aparelho com GPS e magnetômetro ou um emulador com sensores simulados.
No Android Emulator: Extended Controls > Location > Set Location; para orientação,
Virtual Sensors > Magnetic Field. Esta entrega não inclui APK.

## Conferência manual

1. Sem posição, tente cadastrar e confira o bloqueio.
2. Receba uma posição e cadastre um nome; confira as coordenadas na lista.
3. Tente salvar nome vazio e depois cancelar; a lista não deve mudar.
4. Pressione um waypoint por alguns instantes: aparecem distância, azimute e STOP.
5. Mude a posição simulada: distância e azimute devem mudar. No destino, a distância
   deve chegar a zero; nesse ponto o azimute não tem uma direção útil.
6. Pressione STOP; navegue novamente e deslize o ponto ativo para excluir.
7. Reinicie o app: retornam os três pontos iniciais, pois não há persistência.

## Validação desta atualização

- dart format lib test: concluído.
- dart analyze: concluído, sem problemas.
- flutter build bundle --debug --no-pub: concluído; compilação Dart e assets.
- flutter test --no-pub: compilação realizada, mas o runner não carregou as suítes
  por bloqueio de conexão local em 127.0.0.1 (SocketException 10057). Os testes
  não são apresentados como aprovados nesta execução.
- Não foi feito build de APK nem teste em dispositivo ou emulador.

Execute os testes no seu ambiente:

```sh
flutter analyze
flutter test
```

Os testes cobrem cadastro, cancelamento, exclusão, STOP, atualização da navegação,
coordenadas coincidentes e distâncias/azimutes para coordenadas conhecidas.

## Git e entrega

Esta é uma base genérica, sem nome de aluno no código, identificadores, testes ou
metadados Git. O pacote Dart é kgps_locator e o identificador Android é
com.example.kgps_locator. Não é necessário editar esses nomes para publicar.

O repositório é independente do projeto pessoal usado anteriormente. Os commits
foram criados nesta geração a partir dos estados de cada etapa, sem copiar autores,
datas ou objetos Git pessoais. O autor técnico local é Atividades KG, com endereço
atividades-kg@example.invalid, que não representa uma conta de aluno.

As mensagens exigidas pelo PDF são usadas nos respectivos estados de implementação,
incluindo commits separados de cadastro e exclusão. Não há remote configurado e não
foi realizada publicação no GitHub. A ferramenta de publicação cuida das contas.

O ZIP inclui .git completo, branch main e wrappers Gradle; exclui caches,
dependências instaladas e caminhos locais. Selecione a pasta ou o ZIP no publicador.

As respostas às questões estão em RESPOSTAS.md.
