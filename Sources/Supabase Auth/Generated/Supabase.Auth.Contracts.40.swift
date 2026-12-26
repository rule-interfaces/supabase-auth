public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorizations: Authorizations.Interface, Sendable {
        public protocol Interface {
            func get(authorizationId: String) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Get
            func consent(
                authorizationId: String,
                _ request: SupabaseAuthContracts.API.Oauth.Authorizations.Request.Consent
            ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Consent
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorizations: HTTP.Interface {}

extension SupabaseAuthContracts.API.Oauth.Authorizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/oauth/authorizations"
        \.authorizationId
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorizations.Consent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/oauth/authorizations"
        \.authorizationId
        "consent"
        HTTP.Body.json(SupabaseAuthContracts.API.Oauth.Authorizations.Request.Consent.self)
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorizations {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Oauth.Authorizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Consent: Hashable, Sendable, JSON.Coded {
        public var action: SupabaseAuthContracts.API.Oauth.Authorizations.Request.Consent.Action

        public init(action: SupabaseAuthContracts.API.Oauth.Authorizations.Request.Consent.Action) {
            self.action = action
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorizations {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Oauth.Authorizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var authorizationId: String?
        public var redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var client: SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Get.Client?
        public var user: SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Get.User?
        public var scope: String?
        public var redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            authorizationId: String? = nil,
            redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            client: SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Get.Client? = nil,
            user: SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Get.User? = nil,
            scope: String? = nil,
            redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.authorizationId = authorizationId
            self.redirectUri = redirectUri
            self.client = client
            self.user = user
            self.scope = scope
            self.redirectUrl = redirectUrl
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Consent: Hashable, Sendable, JSON.Coded {
        public var redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.redirectUrl = redirectUrl
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Client: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.name = name
            self.uri = uri
            self.logoUri = logoUri
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.email = email
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorizations.Request.Consent.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approve": .approve
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approve: "approve"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorizations.Request.Consent {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case deny
        case other(String)
    }
}
