# supabase-auth

An unofficial interface for the Supabase API. Not affiliated with Supabase.

Use this package when a program signs users up and in, or manages them, through Supabase Auth.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/supabase-auth", branch: "main")`
- `.product(name: "Supabase Auth", package: "supabase-auth")`
- `.product(name: "Supabase Auth HTTP Client", package: "supabase-auth")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Supabase Auth Test Support", package: "supabase-auth")`

## Products

- `Supabase Auth` (library)
- `Supabase Auth HTTP Client` (library)
- `Supabase Auth Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `SupabaseAuthContracts.API.Admin.Audit`

- `list(_:)`: `GET /`

### `SupabaseAuthContracts.API.Admin.CustomProviders`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(identifier:)`: `GET /`
- `update(identifier:_:)`: `PUT /`
- `delete(identifier:)`: `DELETE /`

### `SupabaseAuthContracts.API.Admin.GenerateLink`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Admin.Oauth.Clients`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(clientId:)`: `GET /`
- `update(clientId:_:)`: `PUT /`
- `delete(clientId:)`: `DELETE /`
- `regenerateSecret(clientId:)`: `POST /`

### `SupabaseAuthContracts.API.Admin.Sso.Providers`

- `list()`: `GET /`
- `create(_:)`: `POST /`
- `get(ssoProviderId:)`: `GET /`
- `update(ssoProviderId:_:)`: `PUT /`
- `delete(ssoProviderId:)`: `DELETE /`

### `SupabaseAuthContracts.API.Admin.Users`

- `list(_:)`: `GET /`
- `get(userId:)`: `GET /`
- `update(userId:_:)`: `PUT /`
- `delete(userId:_:)`: `DELETE /`

### `SupabaseAuthContracts.API.Admin.Users.Factors`

- `list(userId:)`: `GET /`
- `update(userId:factorId:_:)`: `PUT /`
- `delete(userId:factorId:)`: `DELETE /`

### `SupabaseAuthContracts.API.Authorize`

- `get(_:)`: `GET /`

### `SupabaseAuthContracts.API.Callback`

- `get()`: `GET /`
- `create()`: `POST /`

### `SupabaseAuthContracts.API.Factors`

- `create(_:)`: `POST /`
- `challenge(factorId:_:)`: `POST /`
- `verify(factorId:_:)`: `POST /`
- `delete(factorId:)`: `DELETE /`

### `SupabaseAuthContracts.API.Factors.RecoveryCodes`

- `get()`: `GET /`
- `create(_:)`: `POST /`
- `delete()`: `DELETE /`

### `SupabaseAuthContracts.API.Factors.RecoveryCodes.Regenerate`

- `create()`: `POST /`

### `SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Health`

- `get()`: `GET /`

### `SupabaseAuthContracts.API.Invite`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Logout`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Magiclink`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Oauth.Authorizations`

- `get(authorizationId:)`: `GET /`
- `consent(authorizationId:_:)`: `POST /`

### `SupabaseAuthContracts.API.Oauth.Authorize`

- `get(_:)`: `GET /`

### `SupabaseAuthContracts.API.Oauth.Clients.Register`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Oauth.Token`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Otp`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Reauthenticate`

- `get()`: `GET /`

### `SupabaseAuthContracts.API.Recover`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Resend`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Settings`

- `get()`: `GET /`

### `SupabaseAuthContracts.API.Signup`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Sso`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Sso.Saml.Acs`

- `create(_:)`: `POST /`

### `SupabaseAuthContracts.API.Sso.Saml.Metadata`

- `get(_:)`: `GET /`

### `SupabaseAuthContracts.API.Token`

- `create(_:_:)`: `POST /`

### `SupabaseAuthContracts.API.User`

- `get()`: `GET /`
- `update(_:)`: `PUT /`

### `SupabaseAuthContracts.API.User.Identities`

- `delete(identityId:)`: `DELETE /`

### `SupabaseAuthContracts.API.User.Identities.Authorize`

- `get(_:)`: `GET /`

### `SupabaseAuthContracts.API.User.Oauth.Grants`

- `list()`: `GET /`
- `delete(_:)`: `DELETE /`

### `SupabaseAuthContracts.API.Verify`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`

## Laws

- `Supabase.Auth.API.Laws.reads(_:)`

## Left out

- What the server answers and Supabase's description does not state, among them `/passkeys`, `POST /admin/users`, `/oauth/userinfo`, `/.well-known` and SCIM.
- The redirect of `POST /sso`: send `skipHttpRedirect: true`, and the reply holds the address. Every other call that answers with a redirect gives its address: `authorize.getReply(provider: "google").headers.location`, over a client that does not follow redirects.
- Reading `DELETE /factors/recovery-codes` and `POST /factors/recovery-codes/verify` as a server: the router takes `recovery-codes` for the id of a factor. A client sends both calls as it should.
- Keeping and renewing a session: `Supabase.Auth.client(at:key:token:over:)` sends the token it is given.

## Notice

`Tests/Fixtures/openapi.yaml` is Supabase's own description, 64 operations, copied unchanged from [supabase/auth](https://github.com/supabase/auth/blob/de07a71a7245e11076c5cc385afd6cd55b71ef76/openapi.yaml). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Supabase, which neither makes nor endorses it.

The generated code follows Supabase's server where the description differs from it: the SAML calls stand at `/sso/saml`, `/reauthenticate` is a GET, an SSO provider has `domains`, and the other corrections in `Tests/Fixtures/profile.json`. `swift run --traits Generator "Supabase Auth Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
