# Contrato: perfil

Endpoints da feature `profile`. Todos exigem sessão e aceites vigentes, exceto quando indicado.

## Modelos

```yaml
ProfileView:
  username: String
  avatarUrl: String?
  bio: String?          # nulo quando privado e visto por outra pessoa
  platforms: List<Platform>
  visibility: ProfileVisibility
  stats: ProfileStats?  # nulo quando privado e visto por outra pessoa
  isOwn: bool
  isBlockedByMe: bool

ProfileStats:
  completedGames: int
  hoursPlayed: double
  averageRating: double?
```

Favoritos não fazem parte do contrato nesta spec; o app mostra os 5 espaços vazios (FR-018). A 003 acrescenta `favorites`.

## Configuração inicial

| Chamada | Entrada | Saída | Erros |
| --- | --- | --- | --- |
| `profile.checkUsername` | `username` | `{ available: bool, suggestions: List<String> }` | formato inválido |
| `profile.create` | `username`, `platforms` | `ProfileView` | nome ocupado (`UsernameTakenException` com sugestões); perfil já existe |

O tema escolhido no terceiro passo fica só no aparelho (preferência local da 001).

## Meu perfil e edição

| Chamada | Entrada | Saída | Erros |
| --- | --- | --- | --- |
| `profile.mine` | — | `ProfileView` ou nulo se ainda não há perfil | |
| `profile.update` | `username?`, `bio?`, `platforms?` | `ProfileView` | nome ocupado; bio > 160; formato inválido |
| `profile.uploadAvatar` | bytes da imagem | `avatarUrl` | formato fora de JPEG, PNG e WebP; > 5 MB |
| `profile.removeAvatar` | — | `ProfileView` | |
| `profile.setVisibility` | `ProfileVisibility` | `ProfileView` | |

## Perfil de outra pessoa

| Chamada | Entrada | Saída |
| --- | --- | --- |
| `profile.byUsername` | `username` | `ProfileView` ou `ProfileUnavailableException` |

`ProfileUnavailableException` é a mesma para perfil inexistente, excluído e bloqueio em qualquer sentido (FR-023). Perfil privado devolve só `username`, `avatarUrl` e `visibility` (FR-022).

## Avatar

`GET /avatars/<arquivo>.jpg` serve a imagem regravada (512 × 512, JPEG, sem metadados). O nome do arquivo é aleatório e muda a cada troca.
