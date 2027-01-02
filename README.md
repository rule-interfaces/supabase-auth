# supabase-auth

An unofficial interface for the Supabase API. Not affiliated with or endorsed by Supabase.

Use this package when a program signs users up and in, or manages them, through Supabase Auth.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/supabase-auth", branch: "main")`
- `.product(name: "Supabase Auth", package: "supabase-auth")`
- `.product(name: "Supabase Auth HTTP Client", package: "supabase-auth")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Supabase Auth Test Support", package: "supabase-auth")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

The generated code follows Supabase's server where the description differs from it: the SAML calls stand at `/sso/saml`, `/reauthenticate` is a GET, an SSO provider has `domains`, and the other corrections in `Tests/Fixtures/profile.json`. `swift run --traits Generator "Supabase Auth Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.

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

## Interface

### Supabase_Auth

- `Supabase.Auth.API` (typealias)
- `Supabase.Auth.Key` (struct)
- `Supabase.Auth.Path` (struct)
- `Supabase.Auth.Path.Admin` (struct)
- `Supabase.Auth.Path.Admin.Audit` (struct)
- `Supabase.Auth.Path.Admin.CustomProvider` (struct)
- `Supabase.Auth.Path.Admin.CustomProviders` (struct)
- `Supabase.Auth.Path.Admin.GenerateLink` (struct)
- `Supabase.Auth.Path.Admin.Oauth` (struct)
- `Supabase.Auth.Path.Admin.Oauth.Client` (struct)
- `Supabase.Auth.Path.Admin.Oauth.Clients` (struct)
- `Supabase.Auth.Path.Admin.Sso` (struct)
- `Supabase.Auth.Path.Admin.Sso.Provider` (struct)
- `Supabase.Auth.Path.Admin.Sso.Providers` (struct)
- `Supabase.Auth.Path.Admin.User` (struct)
- `Supabase.Auth.Path.Admin.User.Factor` (struct)
- `Supabase.Auth.Path.Admin.User.Factors` (struct)
- `Supabase.Auth.Path.Admin.Users` (struct)
- `Supabase.Auth.Path.Authorize` (struct)
- `Supabase.Auth.Path.Callback` (struct)
- `Supabase.Auth.Path.Factor` (struct)
- `Supabase.Auth.Path.Factors` (struct)
- `Supabase.Auth.Path.Factors.RecoveryCodes` (struct)
- `Supabase.Auth.Path.Factors.RecoveryCodes.Regenerate` (struct)
- `Supabase.Auth.Path.Factors.RecoveryCodes.Verify` (struct)
- `Supabase.Auth.Path.Health` (struct)
- `Supabase.Auth.Path.Invite` (struct)
- `Supabase.Auth.Path.Logout` (struct)
- `Supabase.Auth.Path.Magiclink` (struct)
- `Supabase.Auth.Path.Oauth` (struct)
- `Supabase.Auth.Path.Oauth.Authorization` (struct)
- `Supabase.Auth.Path.Oauth.Authorizations` (struct)
- `Supabase.Auth.Path.Oauth.Authorize` (struct)
- `Supabase.Auth.Path.Oauth.Clients` (struct)
- `Supabase.Auth.Path.Oauth.Clients.Register` (struct)
- `Supabase.Auth.Path.Oauth.Token` (struct)
- `Supabase.Auth.Path.Otp` (struct)
- `Supabase.Auth.Path.Reauthenticate` (struct)
- `Supabase.Auth.Path.Recover` (struct)
- `Supabase.Auth.Path.Resend` (struct)
- `Supabase.Auth.Path.Settings` (struct)
- `Supabase.Auth.Path.Signup` (struct)
- `Supabase.Auth.Path.Sso` (struct)
- `Supabase.Auth.Path.Sso.Saml` (struct)
- `Supabase.Auth.Path.Sso.Saml.Acs` (struct)
- `Supabase.Auth.Path.Sso.Saml.Metadata` (struct)
- `Supabase.Auth.Path.Token` (struct)
- `Supabase.Auth.Path.User` (struct)
- `Supabase.Auth.Path.User.Identities` (struct)
- `Supabase.Auth.Path.User.Identities.Authorize` (struct)
- `Supabase.Auth.Path.User.Identity` (struct)
- `Supabase.Auth.Path.User.Oauth` (struct)
- `Supabase.Auth.Path.User.Oauth.Grants` (struct)
- `Supabase.Auth.Path.Verify` (struct)
- `Supabase.Auth.Project` (struct)
- `Supabase.Auth.Token` (struct)
- `SupabaseAuthContracts` (enum)
- `SupabaseAuthContracts.API` (struct)
- `SupabaseAuthContracts.API.Admin` (struct)
- `SupabaseAuthContracts.API.Admin.Audit` (struct)
- `SupabaseAuthContracts.API.Admin.Audit.Interface` (protocol)
- `SupabaseAuthContracts.API.Admin.Audit.Reply` (enum)
- `SupabaseAuthContracts.API.Admin.Audit.Reply.List` (struct)
- `SupabaseAuthContracts.API.Admin.Audit.Reply.List.Payload` (struct)
- `SupabaseAuthContracts.API.Admin.Audit.Request` (enum)
- `SupabaseAuthContracts.API.Admin.Audit.Request.ListQuery` (struct)
- `SupabaseAuthContracts.API.Admin.CustomProviders` (struct)
- `SupabaseAuthContracts.API.Admin.CustomProviders.Interface` (protocol)
- `SupabaseAuthContracts.API.Admin.CustomProviders.Reply` (enum)
- `SupabaseAuthContracts.API.Admin.CustomProviders.Reply.List` (struct)
- `SupabaseAuthContracts.API.Admin.CustomProviders.Request` (enum)
- `SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create` (struct)
- `SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create.ClientAuthMethod` (enum)
- `SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create.ProviderType` (enum)
- `SupabaseAuthContracts.API.Admin.CustomProviders.Request.ListQuery` (struct)
- `SupabaseAuthContracts.API.Admin.CustomProviders.Request.ListQuery.TypeValue` (enum)
- `SupabaseAuthContracts.API.Admin.CustomProviders.Request.Update` (struct)
- `SupabaseAuthContracts.API.Admin.CustomProviders.Request.Update.ClientAuthMethod` (enum)
- `SupabaseAuthContracts.API.Admin.GenerateLink` (struct)
- `SupabaseAuthContracts.API.Admin.GenerateLink.Interface` (protocol)
- `SupabaseAuthContracts.API.Admin.GenerateLink.Reply` (enum)
- `SupabaseAuthContracts.API.Admin.GenerateLink.Reply.Create` (struct)
- `SupabaseAuthContracts.API.Admin.GenerateLink.Request` (enum)
- `SupabaseAuthContracts.API.Admin.GenerateLink.Request.Create` (struct)
- `SupabaseAuthContracts.API.Admin.GenerateLink.Request.Create.TypeValue` (enum)
- `SupabaseAuthContracts.API.Admin.Interface` (protocol)
- `SupabaseAuthContracts.API.Admin.Oauth` (struct)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients` (struct)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Interface` (protocol)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Reply` (enum)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Reply.List` (struct)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Request` (enum)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create` (struct)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.ClientType` (enum)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.GrantTypes` (enum)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.TokenEndpointAuthMethod` (enum)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.ListQuery` (struct)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update` (struct)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update.GrantTypes` (enum)
- `SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update.TokenEndpointAuthMethod` (enum)
- `SupabaseAuthContracts.API.Admin.Oauth.Interface` (protocol)
- `SupabaseAuthContracts.API.Admin.Sso` (struct)
- `SupabaseAuthContracts.API.Admin.Sso.Interface` (protocol)
- `SupabaseAuthContracts.API.Admin.Sso.Providers` (struct)
- `SupabaseAuthContracts.API.Admin.Sso.Providers.Interface` (protocol)
- `SupabaseAuthContracts.API.Admin.Sso.Providers.Reply` (enum)
- `SupabaseAuthContracts.API.Admin.Sso.Providers.Reply.List` (struct)
- `SupabaseAuthContracts.API.Admin.Sso.Providers.Request` (enum)
- `SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Create` (struct)
- `SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Create.TypeValue` (enum)
- `SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Update` (struct)
- `SupabaseAuthContracts.API.Admin.Users` (struct)
- `SupabaseAuthContracts.API.Admin.Users.Factors` (struct)
- `SupabaseAuthContracts.API.Admin.Users.Factors.Interface` (protocol)
- `SupabaseAuthContracts.API.Admin.Users.Interface` (protocol)
- `SupabaseAuthContracts.API.Admin.Users.Reply` (enum)
- `SupabaseAuthContracts.API.Admin.Users.Reply.List` (struct)
- `SupabaseAuthContracts.API.Admin.Users.Request` (enum)
- `SupabaseAuthContracts.API.Admin.Users.Request.Delete` (struct)
- `SupabaseAuthContracts.API.Admin.Users.Request.ListQuery` (struct)
- `SupabaseAuthContracts.API.Admin.Users.Request.Update` (struct)
- `SupabaseAuthContracts.API.Authorize` (struct)
- `SupabaseAuthContracts.API.Authorize.Interface` (protocol)
- `SupabaseAuthContracts.API.Authorize.Reply` (enum)
- `SupabaseAuthContracts.API.Authorize.Reply.GetHeaders` (struct)
- `SupabaseAuthContracts.API.Authorize.Reply.GetHeaders.Values` (struct)
- `SupabaseAuthContracts.API.Authorize.Request` (enum)
- `SupabaseAuthContracts.API.Authorize.Request.GetQuery` (struct)
- `SupabaseAuthContracts.API.Authorize.Request.GetQuery.CodeChallengeMethod` (enum)
- `SupabaseAuthContracts.API.Callback` (struct)
- `SupabaseAuthContracts.API.Callback.Interface` (protocol)
- `SupabaseAuthContracts.API.Callback.Reply` (enum)
- `SupabaseAuthContracts.API.Callback.Reply.CreateHeaders` (struct)
- `SupabaseAuthContracts.API.Callback.Reply.CreateHeaders.Values` (struct)
- `SupabaseAuthContracts.API.Callback.Reply.GetHeaders` (struct)
- `SupabaseAuthContracts.API.Callback.Reply.GetHeaders.Values` (struct)
- `SupabaseAuthContracts.API.Factors` (struct)
- `SupabaseAuthContracts.API.Factors.Interface` (protocol)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes` (struct)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes.Interface` (protocol)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes.Regenerate` (struct)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes.Regenerate.Interface` (protocol)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes.Reply` (enum)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes.Reply.Delete` (struct)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes.Request` (enum)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes.Request.Create` (struct)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify` (struct)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify.Interface` (protocol)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify.Request` (enum)
- `SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify.Request.Create` (struct)
- `SupabaseAuthContracts.API.Factors.Reply` (enum)
- `SupabaseAuthContracts.API.Factors.Reply.Challenge` (enum)
- `SupabaseAuthContracts.API.Factors.Reply.Create` (struct)
- `SupabaseAuthContracts.API.Factors.Reply.Create.Totp` (struct)
- `SupabaseAuthContracts.API.Factors.Reply.Create.TypeValue` (enum)
- `SupabaseAuthContracts.API.Factors.Reply.Delete` (struct)
- `SupabaseAuthContracts.API.Factors.Request` (enum)
- `SupabaseAuthContracts.API.Factors.Request.Challenge` (struct)
- `SupabaseAuthContracts.API.Factors.Request.Challenge.Channel` (enum)
- `SupabaseAuthContracts.API.Factors.Request.Create` (struct)
- `SupabaseAuthContracts.API.Factors.Request.Create.FactorType` (enum)
- `SupabaseAuthContracts.API.Factors.Request.Verify` (struct)
- `SupabaseAuthContracts.API.Factors.Request.Verify.Webauthn` (struct)
- `SupabaseAuthContracts.API.Factors.Request.Verify.Webauthn.TypeValue` (enum)
- `SupabaseAuthContracts.API.Health` (struct)
- `SupabaseAuthContracts.API.Health.Interface` (protocol)
- `SupabaseAuthContracts.API.Health.Reply` (enum)
- `SupabaseAuthContracts.API.Health.Reply.Get` (struct)
- `SupabaseAuthContracts.API.Interface` (protocol)
- `SupabaseAuthContracts.API.Invite` (struct)
- `SupabaseAuthContracts.API.Invite.Interface` (protocol)
- `SupabaseAuthContracts.API.Invite.Request` (enum)
- `SupabaseAuthContracts.API.Invite.Request.Create` (struct)
- `SupabaseAuthContracts.API.Logout` (struct)
- `SupabaseAuthContracts.API.Logout.Interface` (protocol)
- `SupabaseAuthContracts.API.Logout.Request` (enum)
- `SupabaseAuthContracts.API.Logout.Request.CreateQuery` (struct)
- `SupabaseAuthContracts.API.Logout.Request.CreateQuery.Scope` (enum)
- `SupabaseAuthContracts.API.Magiclink` (struct)
- `SupabaseAuthContracts.API.Magiclink.Interface` (protocol)
- `SupabaseAuthContracts.API.Magiclink.Request` (enum)
- `SupabaseAuthContracts.API.Magiclink.Request.Create` (struct)
- `SupabaseAuthContracts.API.Oauth` (struct)
- `SupabaseAuthContracts.API.Oauth.Authorizations` (struct)
- `SupabaseAuthContracts.API.Oauth.Authorizations.Interface` (protocol)
- `SupabaseAuthContracts.API.Oauth.Authorizations.Reply` (enum)
- `SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Consent` (struct)
- `SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Get` (struct)
- `SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Get.Client` (struct)
- `SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Get.User` (struct)
- `SupabaseAuthContracts.API.Oauth.Authorizations.Request` (enum)
- `SupabaseAuthContracts.API.Oauth.Authorizations.Request.Consent` (struct)
- `SupabaseAuthContracts.API.Oauth.Authorizations.Request.Consent.Action` (enum)
- `SupabaseAuthContracts.API.Oauth.Authorize` (struct)
- `SupabaseAuthContracts.API.Oauth.Authorize.Interface` (protocol)
- `SupabaseAuthContracts.API.Oauth.Authorize.Reply` (enum)
- `SupabaseAuthContracts.API.Oauth.Authorize.Reply.GetHeaders` (struct)
- `SupabaseAuthContracts.API.Oauth.Authorize.Reply.GetHeaders.Values` (struct)
- `SupabaseAuthContracts.API.Oauth.Authorize.Request` (enum)
- `SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery` (struct)
- `SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery.CodeChallengeMethod` (enum)
- `SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery.ResponseType` (enum)
- `SupabaseAuthContracts.API.Oauth.Clients` (struct)
- `SupabaseAuthContracts.API.Oauth.Clients.Interface` (protocol)
- `SupabaseAuthContracts.API.Oauth.Clients.Register` (struct)
- `SupabaseAuthContracts.API.Oauth.Clients.Register.Interface` (protocol)
- `SupabaseAuthContracts.API.Oauth.Clients.Register.Request` (enum)
- `SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create` (struct)
- `SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.ClientType` (enum)
- `SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.GrantTypes` (enum)
- `SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.TokenEndpointAuthMethod` (enum)
- `SupabaseAuthContracts.API.Oauth.Interface` (protocol)
- `SupabaseAuthContracts.API.Oauth.Token` (struct)
- `SupabaseAuthContracts.API.Oauth.Token.Interface` (protocol)
- `SupabaseAuthContracts.API.Oauth.Token.Reply` (enum)
- `SupabaseAuthContracts.API.Oauth.Token.Reply.Create` (struct)
- `SupabaseAuthContracts.API.Oauth.Token.Request` (enum)
- `SupabaseAuthContracts.API.Oauth.Token.Request.Create` (struct)
- `SupabaseAuthContracts.API.Oauth.Token.Request.Create.GrantType` (enum)
- `SupabaseAuthContracts.API.Otp` (struct)
- `SupabaseAuthContracts.API.Otp.Interface` (protocol)
- `SupabaseAuthContracts.API.Otp.Reply` (enum)
- `SupabaseAuthContracts.API.Otp.Reply.Create` (struct)
- `SupabaseAuthContracts.API.Otp.Request` (enum)
- `SupabaseAuthContracts.API.Otp.Request.Create` (struct)
- `SupabaseAuthContracts.API.Otp.Request.Create.Channel` (enum)
- `SupabaseAuthContracts.API.Otp.Request.Create.CodeChallengeMethod` (enum)
- `SupabaseAuthContracts.API.Reauthenticate` (struct)
- `SupabaseAuthContracts.API.Reauthenticate.Interface` (protocol)
- `SupabaseAuthContracts.API.Recover` (struct)
- `SupabaseAuthContracts.API.Recover.Interface` (protocol)
- `SupabaseAuthContracts.API.Recover.Request` (enum)
- `SupabaseAuthContracts.API.Recover.Request.Create` (struct)
- `SupabaseAuthContracts.API.Recover.Request.Create.CodeChallengeMethod` (enum)
- `SupabaseAuthContracts.API.Resend` (struct)
- `SupabaseAuthContracts.API.Resend.Interface` (protocol)
- `SupabaseAuthContracts.API.Resend.Reply` (enum)
- `SupabaseAuthContracts.API.Resend.Reply.Create` (struct)
- `SupabaseAuthContracts.API.Resend.Request` (enum)
- `SupabaseAuthContracts.API.Resend.Request.Create` (struct)
- `SupabaseAuthContracts.API.Resend.Request.Create.TypeValue` (enum)
- `SupabaseAuthContracts.API.Settings` (struct)
- `SupabaseAuthContracts.API.Settings.Interface` (protocol)
- `SupabaseAuthContracts.API.Settings.Reply` (enum)
- `SupabaseAuthContracts.API.Settings.Reply.Get` (struct)
- `SupabaseAuthContracts.API.Signup` (struct)
- `SupabaseAuthContracts.API.Signup.Interface` (protocol)
- `SupabaseAuthContracts.API.Signup.Reply` (enum)
- `SupabaseAuthContracts.API.Signup.Reply.Create` (enum)
- `SupabaseAuthContracts.API.Signup.Request` (enum)
- `SupabaseAuthContracts.API.Signup.Request.Create` (struct)
- `SupabaseAuthContracts.API.Signup.Request.Create.Channel` (enum)
- `SupabaseAuthContracts.API.Signup.Request.Create.CodeChallengeMethod` (enum)
- `SupabaseAuthContracts.API.Sso` (struct)
- `SupabaseAuthContracts.API.Sso.Interface` (protocol)
- `SupabaseAuthContracts.API.Sso.Reply` (enum)
- `SupabaseAuthContracts.API.Sso.Reply.Create` (struct)
- `SupabaseAuthContracts.API.Sso.Request` (enum)
- `SupabaseAuthContracts.API.Sso.Request.Create` (struct)
- `SupabaseAuthContracts.API.Sso.Request.Create.CodeChallengeMethod` (enum)
- `SupabaseAuthContracts.API.Sso.Saml` (struct)
- `SupabaseAuthContracts.API.Sso.Saml.Acs` (struct)
- `SupabaseAuthContracts.API.Sso.Saml.Acs.Interface` (protocol)
- `SupabaseAuthContracts.API.Sso.Saml.Acs.Reply` (enum)
- `SupabaseAuthContracts.API.Sso.Saml.Acs.Reply.CreateHeaders` (struct)
- `SupabaseAuthContracts.API.Sso.Saml.Acs.Reply.CreateHeaders.Values` (struct)
- `SupabaseAuthContracts.API.Sso.Saml.Acs.Request` (enum)
- `SupabaseAuthContracts.API.Sso.Saml.Acs.Request.Create` (struct)
- `SupabaseAuthContracts.API.Sso.Saml.Interface` (protocol)
- `SupabaseAuthContracts.API.Sso.Saml.Metadata` (struct)
- `SupabaseAuthContracts.API.Sso.Saml.Metadata.Interface` (protocol)
- `SupabaseAuthContracts.API.Sso.Saml.Metadata.Reply` (enum)
- `SupabaseAuthContracts.API.Sso.Saml.Metadata.Reply.GetHeaders` (struct)
- `SupabaseAuthContracts.API.Sso.Saml.Metadata.Reply.GetHeaders.Values` (struct)
- `SupabaseAuthContracts.API.Sso.Saml.Metadata.Request` (enum)
- `SupabaseAuthContracts.API.Sso.Saml.Metadata.Request.GetQuery` (struct)
- `SupabaseAuthContracts.API.Token` (struct)
- `SupabaseAuthContracts.API.Token.Interface` (protocol)
- `SupabaseAuthContracts.API.Token.Request` (enum)
- `SupabaseAuthContracts.API.Token.Request.Create` (struct)
- `SupabaseAuthContracts.API.Token.Request.Create.Chain` (enum)
- `SupabaseAuthContracts.API.Token.Request.Create.Provider` (enum)
- `SupabaseAuthContracts.API.Token.Request.CreateQuery` (struct)
- `SupabaseAuthContracts.API.Token.Request.CreateQuery.GrantType` (enum)
- `SupabaseAuthContracts.API.User` (struct)
- `SupabaseAuthContracts.API.User.Identities` (struct)
- `SupabaseAuthContracts.API.User.Identities.Authorize` (struct)
- `SupabaseAuthContracts.API.User.Identities.Authorize.Interface` (protocol)
- `SupabaseAuthContracts.API.User.Identities.Authorize.Reply` (enum)
- `SupabaseAuthContracts.API.User.Identities.Authorize.Reply.GetHeaders` (struct)
- `SupabaseAuthContracts.API.User.Identities.Authorize.Reply.GetHeaders.Values` (struct)
- `SupabaseAuthContracts.API.User.Identities.Authorize.Request` (enum)
- `SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery` (struct)
- `SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery.CodeChallengeMethod` (enum)
- `SupabaseAuthContracts.API.User.Identities.Interface` (protocol)
- `SupabaseAuthContracts.API.User.Interface` (protocol)
- `SupabaseAuthContracts.API.User.Oauth` (struct)
- `SupabaseAuthContracts.API.User.Oauth.Grants` (struct)
- `SupabaseAuthContracts.API.User.Oauth.Grants.Interface` (protocol)
- `SupabaseAuthContracts.API.User.Oauth.Grants.Reply` (enum)
- `SupabaseAuthContracts.API.User.Oauth.Grants.Reply.List` (struct)
- `SupabaseAuthContracts.API.User.Oauth.Grants.Reply.List.Client` (struct)
- `SupabaseAuthContracts.API.User.Oauth.Grants.Request` (enum)
- `SupabaseAuthContracts.API.User.Oauth.Grants.Request.DeleteQuery` (struct)
- `SupabaseAuthContracts.API.User.Oauth.Interface` (protocol)
- `SupabaseAuthContracts.API.User.Request` (enum)
- `SupabaseAuthContracts.API.User.Request.Update` (struct)
- `SupabaseAuthContracts.API.User.Request.Update.Channel` (enum)
- `SupabaseAuthContracts.API.Verify` (struct)
- `SupabaseAuthContracts.API.Verify.Interface` (protocol)
- `SupabaseAuthContracts.API.Verify.Reply` (enum)
- `SupabaseAuthContracts.API.Verify.Reply.GetHeaders` (struct)
- `SupabaseAuthContracts.API.Verify.Reply.GetHeaders.Values` (struct)
- `SupabaseAuthContracts.API.Verify.Request` (enum)
- `SupabaseAuthContracts.API.Verify.Request.Create` (struct)
- `SupabaseAuthContracts.API.Verify.Request.Create.TypeValue` (enum)
- `SupabaseAuthContracts.API.Verify.Request.GetQuery` (struct)
- `SupabaseAuthContracts.API.Verify.Request.GetQuery.TypeValue` (enum)

### Supabase_Auth_Test_Support

- `SupabaseAuthContracts.API.Laws` (enum)

### Supabase_Auth_Types

- `65` (generated declarations)

## Operations

### `SupabaseAuthContracts.API.Admin.Audit`

- `list(_:)`: `GET /auth/v1/admin/audit`

### `SupabaseAuthContracts.API.Admin.CustomProviders`

- `list(_:)`: `GET /auth/v1/admin/custom-providers`
- `create(_:)`: `POST /auth/v1/admin/custom-providers`
- `get(identifier:)`: `GET /auth/v1/admin/custom-providers/{identifier}`
- `update(identifier:_:)`: `PUT /auth/v1/admin/custom-providers/{identifier}`
- `delete(identifier:)`: `DELETE /auth/v1/admin/custom-providers/{identifier}`

### `SupabaseAuthContracts.API.Admin.GenerateLink`

- `create(_:)`: `POST /auth/v1/admin/generate_link`

### `SupabaseAuthContracts.API.Admin.Oauth.Clients`

- `list(_:)`: `GET /auth/v1/admin/oauth/clients`
- `create(_:)`: `POST /auth/v1/admin/oauth/clients`
- `get(clientId:)`: `GET /auth/v1/admin/oauth/clients/{clientId}`
- `update(clientId:_:)`: `PUT /auth/v1/admin/oauth/clients/{clientId}`
- `delete(clientId:)`: `DELETE /auth/v1/admin/oauth/clients/{clientId}`
- `regenerateSecret(clientId:)`: `POST /auth/v1/admin/oauth/clients/{clientId}/regenerate_secret`

### `SupabaseAuthContracts.API.Admin.Sso.Providers`

- `list()`: `GET /auth/v1/admin/sso/providers`
- `create(_:)`: `POST /auth/v1/admin/sso/providers`
- `get(ssoProviderId:)`: `GET /auth/v1/admin/sso/providers/{ssoProviderId}`
- `update(ssoProviderId:_:)`: `PUT /auth/v1/admin/sso/providers/{ssoProviderId}`
- `delete(ssoProviderId:)`: `DELETE /auth/v1/admin/sso/providers/{ssoProviderId}`

### `SupabaseAuthContracts.API.Admin.Users`

- `list(_:)`: `GET /auth/v1/admin/users`
- `get(userId:)`: `GET /auth/v1/admin/users/{userId}`
- `update(userId:_:)`: `PUT /auth/v1/admin/users/{userId}`
- `delete(userId:_:)`: `DELETE /auth/v1/admin/users/{userId}`

### `SupabaseAuthContracts.API.Admin.Users.Factors`

- `list(userId:)`: `GET /auth/v1/admin/users/{userId}/factors`
- `update(userId:factorId:_:)`: `PUT /auth/v1/admin/users/{userId}/factors/{factorId}`
- `delete(userId:factorId:)`: `DELETE /auth/v1/admin/users/{userId}/factors/{factorId}`

### `SupabaseAuthContracts.API.Authorize`

- `get(_:)`: `GET /auth/v1/authorize`

### `SupabaseAuthContracts.API.Callback`

- `get()`: `GET /auth/v1/callback`
- `create()`: `POST /auth/v1/callback`

### `SupabaseAuthContracts.API.Factors`

- `create(_:)`: `POST /auth/v1/factors`
- `challenge(factorId:_:)`: `POST /auth/v1/factors/{factorId}/challenge`
- `verify(factorId:_:)`: `POST /auth/v1/factors/{factorId}/verify`
- `delete(factorId:)`: `DELETE /auth/v1/factors/{factorId}`

### `SupabaseAuthContracts.API.Factors.RecoveryCodes`

- `get()`: `GET /auth/v1/factors/recovery-codes`
- `create(_:)`: `POST /auth/v1/factors/recovery-codes`
- `delete()`: `DELETE /auth/v1/factors/recovery-codes`

### `SupabaseAuthContracts.API.Factors.RecoveryCodes.Regenerate`

- `create()`: `POST /auth/v1/factors/recovery-codes/regenerate`

### `SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify`

- `create(_:)`: `POST /auth/v1/factors/recovery-codes/verify`

### `SupabaseAuthContracts.API.Health`

- `get()`: `GET /auth/v1/health`

### `SupabaseAuthContracts.API.Invite`

- `create(_:)`: `POST /auth/v1/invite`

### `SupabaseAuthContracts.API.Logout`

- `create(_:)`: `POST /auth/v1/logout`

### `SupabaseAuthContracts.API.Magiclink`

- `create(_:)`: `POST /auth/v1/magiclink`

### `SupabaseAuthContracts.API.Oauth.Authorizations`

- `get(authorizationId:)`: `GET /auth/v1/oauth/authorizations/{authorizationId}`
- `consent(authorizationId:_:)`: `POST /auth/v1/oauth/authorizations/{authorizationId}/consent`

### `SupabaseAuthContracts.API.Oauth.Authorize`

- `get(_:)`: `GET /auth/v1/oauth/authorize`

### `SupabaseAuthContracts.API.Oauth.Clients.Register`

- `create(_:)`: `POST /auth/v1/oauth/clients/register`

### `SupabaseAuthContracts.API.Oauth.Token`

- `create(_:)`: `POST /auth/v1/oauth/token`

### `SupabaseAuthContracts.API.Otp`

- `create(_:)`: `POST /auth/v1/otp`

### `SupabaseAuthContracts.API.Reauthenticate`

- `get()`: `GET /auth/v1/reauthenticate`

### `SupabaseAuthContracts.API.Recover`

- `create(_:)`: `POST /auth/v1/recover`

### `SupabaseAuthContracts.API.Resend`

- `create(_:)`: `POST /auth/v1/resend`

### `SupabaseAuthContracts.API.Settings`

- `get()`: `GET /auth/v1/settings`

### `SupabaseAuthContracts.API.Signup`

- `create(_:)`: `POST /auth/v1/signup`

### `SupabaseAuthContracts.API.Sso`

- `create(_:)`: `POST /auth/v1/sso`

### `SupabaseAuthContracts.API.Sso.Saml.Acs`

- `create(_:)`: `POST /auth/v1/sso/saml/acs`

### `SupabaseAuthContracts.API.Sso.Saml.Metadata`

- `get(_:)`: `GET /auth/v1/sso/saml/metadata`

### `SupabaseAuthContracts.API.Token`

- `create(_:_:)`: `POST /auth/v1/token`

### `SupabaseAuthContracts.API.User`

- `get()`: `GET /auth/v1/user`
- `update(_:)`: `PUT /auth/v1/user`

### `SupabaseAuthContracts.API.User.Identities`

- `delete(identityId:)`: `DELETE /auth/v1/user/identities/{identityId}`

### `SupabaseAuthContracts.API.User.Identities.Authorize`

- `get(_:)`: `GET /auth/v1/user/identities/authorize`

### `SupabaseAuthContracts.API.User.Oauth.Grants`

- `list()`: `GET /auth/v1/user/oauth/grants`
- `delete(_:)`: `DELETE /auth/v1/user/oauth/grants`

### `SupabaseAuthContracts.API.Verify`

- `get(_:)`: `GET /auth/v1/verify`
- `create(_:)`: `POST /auth/v1/verify`

## Laws

- `Supabase.Auth.API.Laws.reads(_:)`

## Left out

- What the server answers and Supabase's description does not state, among them `/passkeys`, `POST /admin/users`, `/oauth/userinfo`, `/.well-known` and SCIM.
- The redirect of `POST /sso`: send `skipHttpRedirect: true`, and the reply holds the address. Every other call that answers with a redirect gives its address: `authorize.getReply(provider: "google").headers.location`, over a client that does not follow redirects.
- Keeping and renewing a session: `Supabase.Auth.client(at:key:token:over:)` sends the token it is given.

## Notice

`Tests/Fixtures/openapi.yaml` is Supabase's own description, 64 operations, copied unchanged from [supabase/auth](https://github.com/supabase/auth/blob/de07a71a7245e11076c5cc385afd6cd55b71ef76/openapi.yaml). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Supabase, which neither makes nor endorses it.
