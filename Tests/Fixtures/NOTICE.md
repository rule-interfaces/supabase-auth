# Notice

`openapi.yaml` in this folder is Supabase's description of the API of Supabase Auth, copied from
https://github.com/supabase/auth at commit `de07a71a7245e11076c5cc385afd6cd55b71ef76` (committed 2 December 2026),
where it has the same name. It was copied on 26 December 2026; it was then still the newest version there.
It is licensed under the MIT License, the text of which is in `LICENSE`, unchanged from that commit.

The file was not changed: it is byte-identical to the one at that commit.

## Corrections

The generator reads the description with the corrections of `profile.json`. Each follows the server's own code in the
same repository at commit `513f51435e080d9c41b2844ff1ed007a2b198192`, in `internal/api` unless a folder is named.

| Correction | Source |
|---|---|
| `/saml/metadata` and `/saml/acs` stand below `/sso` | `api.go` |
| `/sso/saml/metadata` answers with a document of type `application/xml` | `samlmetadata.go` |
| `/sso/saml/acs` takes its fields as a form, and answers with 302 or 303 | `samlacs.go` |
| `/reauthenticate` is a GET | `api.go` |
| `/authorize` and `/user/identities/authorize` also take `code_challenge`, and `scopes` may be left out | `external.go`, `identity.go`, `pkce.go` |
| `GET /verify` answers with 303 | `verify.go` |
| `/verify` also takes the type `email` | `verify.go`, `internal/mailer/mailer.go` |
| `/admin/generate_link` also takes the type `invite`, and gives the user with the link | `mail.go` |
| `PUT /admin/users/{userId}` takes the fields an administrator can set | `admin.go` |
| `GET /oauth/authorizations/{authorization_id}` gives `redirect_url` where consent was given before | `oauthserver/authorize.go` |
| `external` of `/settings` is a flag for each provider; `keys` of a SAML attribute mapping is an attribute for each key | `settings.go`, `internal/models/sso.go` |
| an SSO provider has `domains`, not `sso_domains` | `internal/models/sso.go` |
| the `id` of an identity is the provider's own text, no UUID | `internal/models/identity.go` |
| a user always has an `id`, by which a sign-up that gives a user is told from one that gives a session | `internal/models/user.go` |

`x-lists` is no correction: it names the four calls that give a page `list`.
