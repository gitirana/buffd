# Quickstart: Conta e perfil

Roteiro para provar a spec 002 de ponta a ponta. Contratos em [contracts/](contracts/); tabelas em [data-model.md](data-model.md).

## Pré-requisitos

- Ambiente da 001 rodando (README, "Como rodar").
- No `passwords.yaml` local: `emailSecretHashPepper` e `serverSideSessionKeyHashPepper`. Sem `brevoApiKey`, os códigos aparecem no log do servidor.
- Para os provedores sociais: as chaves do research R17 no `passwords.yaml` (local) ou no Render (homologação). Sem elas, os botões não aparecem.

```bash
cd packages/buffd_server
serverpod generate
serverpod create-migration
dart bin/main.dart --apply-migrations
```

```bash
cd packages/buffd_flutter
flutter run -d chrome
```

## 1. Cadastro por e-mail (US1, SC-001)

1. Boas-vindas → Criar conta. Data de nascimento de 2015: erro de idade mínima e nenhum código enviado.
2. Data adulta, sem marcar o aceite: o checkbox fica em erro.
3. Com aceite: tela "Confirmar e-mail". Código errado: erro; código do log: conta criada.
4. Configuração inicial: nome `lia.joga`, plataformas, tema. Nome já usado: erro com sugestões.
5. Chega ao Início. Cronometrar do passo 1 ao Início: até 2 minutos.

Esperado no banco: uma linha em `account`, `profile`, `profile_platform` e duas em `terms_acceptance`.

## 2. Entrar, sessão e recuperação (US1, SC-003, SC-004)

1. Sair e entrar com a senha certa; errar 5 vezes: bloqueio temporário com a mensagem do design.
2. Fechar e reabrir o app: continua dentro.
3. Recuperar senha com e-mail cadastrado e com e-mail inexistente: mesma resposta nas duas.
4. Abrir o link do log `.../nova-senha?request=...&code=...`: tela "Nova senha" preenchida; salvar uma senha nova; a sessão de outro navegador é encerrada.
5. Mudar o relógio do teste para 31 dias sem uso (teste de integração): a sessão deixa de valer.

## 3. Provedores sociais (US2)

Para cada provedor configurado: primeira entrada pede idade e aceite e leva à configuração inicial; a segunda entra direto. Com o mesmo e-mail de uma conta de senha, o app pede a senha antes de ligar. Steam cria conta sem e-mail.

## 4. Perfil (US3)

1. Meu perfil recém-criado: avatar padrão, estatísticas zeradas e 5 espaços de favoritos vazios.
2. Trocar a foto por um JPEG com localização no EXIF: o arquivo servido tem 512 × 512 e nenhum metadado (`exiftool` vazio).
3. Bio com 161 caracteres: limite visível, não salva o excesso.

## 5. Outro perfil, bloqueio e denúncia (US4, SC-005)

Com duas contas, A e B:

1. B privado: A vê só avatar e nome. B público: A vê tudo.
2. A bloqueia B: em até 5 s, nenhum dos dois abre o perfil do outro, nem por link ("Perfil indisponível").
3. A denuncia B duas vezes pelo mesmo motivo: a segunda responde "já denunciado"; uma linha `pending` em `report`.

## 6. Configurações e LGPD (US5, SC-006, SC-007)

1. Aparência: Gamer, Cozy e sistema, mantendo a escolha ao reabrir.
2. Formas de entrar: desligar a única forma é recusado.
3. Sair de todos os aparelhos: as outras sessões caem.
4. Mudar a versão vigente dos termos no servidor: o próximo acesso abre "Novo aceite de termos".
5. Excluir a conta B: B sai, o perfil some para A em até 5 s e nenhuma linha com o id de B resta nas tabelas do [data-model.md](data-model.md) nem no armazenamento de avatares.

## 7. Qualidade

```bash
melos run analyze
melos run test
melos run test:golden
melos run coverage
```

Esperado: tudo verde e cobertura do domínio ≥ 80%.
