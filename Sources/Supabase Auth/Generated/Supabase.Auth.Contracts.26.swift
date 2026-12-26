public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateLink: GenerateLink.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SupabaseAuthContracts.API.Admin.GenerateLink.Request.Create) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Admin.GenerateLink.Reply.Create
        }
    }
}

extension SupabaseAuthContracts.API.Admin.GenerateLink: HTTP.Interface {}

extension SupabaseAuthContracts.API.Admin.GenerateLink.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/admin/generate_link"
        HTTP.Body.json(SupabaseAuthContracts.API.Admin.GenerateLink.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Admin.GenerateLink {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Admin.GenerateLink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: SupabaseAuthContracts.API.Admin.GenerateLink.Request.Create.TypeValue
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var newEmail: Coder::Coder.Text<Email::Email.Address>?
        public var password: String?
        public var data: JSON?
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            type: SupabaseAuthContracts.API.Admin.GenerateLink.Request.Create.TypeValue,
            email: Coder::Coder.Text<Email::Email.Address>,
            newEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            password: String? = nil,
            data: JSON? = nil,
            redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.type = type
            self.email = email
            self.newEmail = newEmail
            self.password = password
            self.data = data
            self.redirectTo = redirectTo
        }
    }
}

extension SupabaseAuthContracts.API.Admin.GenerateLink {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Admin.GenerateLink.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var aud: String?
        public var role: String?
        public var email: String?
        public var emailConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var phone: String?
        public var phoneConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var confirmationSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var confirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recoverySentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var newEmail: Coder::Coder.Text<Email::Email.Address>?
        public var emailChangeSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var newPhone: String?
        public var phoneChangeSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reauthenticationSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastSignInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var appMetadata: JSON?
        public var userMetadata: JSON?
        public var factors: [Supabase.Auth.MFAFactor]?
        public var identities: [Supabase.Auth.Identity]?
        public var bannedUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isAnonymous: Bool?
        public var actionLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var emailOtp: String?
        public var hashedToken: String?
        public var verificationType: String?
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            aud: String? = nil,
            role: String? = nil,
            email: String? = nil,
            emailConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            phone: String? = nil,
            phoneConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            confirmationSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            confirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recoverySentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            newEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            emailChangeSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            newPhone: String? = nil,
            phoneChangeSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reauthenticationSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastSignInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            appMetadata: JSON? = nil,
            userMetadata: JSON? = nil,
            factors: [Supabase.Auth.MFAFactor]? = nil,
            identities: [Supabase.Auth.Identity]? = nil,
            bannedUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isAnonymous: Bool? = nil,
            actionLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            emailOtp: String? = nil,
            hashedToken: String? = nil,
            verificationType: String? = nil,
            redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.aud = aud
            self.role = role
            self.email = email
            self.emailConfirmedAt = emailConfirmedAt
            self.phone = phone
            self.phoneConfirmedAt = phoneConfirmedAt
            self.confirmationSentAt = confirmationSentAt
            self.confirmedAt = confirmedAt
            self.recoverySentAt = recoverySentAt
            self.newEmail = newEmail
            self.emailChangeSentAt = emailChangeSentAt
            self.newPhone = newPhone
            self.phoneChangeSentAt = phoneChangeSentAt
            self.reauthenticationSentAt = reauthenticationSentAt
            self.lastSignInAt = lastSignInAt
            self.appMetadata = appMetadata
            self.userMetadata = userMetadata
            self.factors = factors
            self.identities = identities
            self.bannedUntil = bannedUntil
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.isAnonymous = isAnonymous
            self.actionLink = actionLink
            self.emailOtp = emailOtp
            self.hashedToken = hashedToken
            self.verificationType = verificationType
            self.redirectTo = redirectTo
        }
    }
}

extension SupabaseAuthContracts.API.Admin.GenerateLink.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "magiclink": .magiclink
            case "signup": .signup
            case "recovery": .recovery
            case "email_change_current": .emailChangeCurrent
            case "email_change_new": .emailChangeNew
            case "invite": .invite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .magiclink: "magiclink"
        case .signup: "signup"
        case .recovery: "recovery"
        case .emailChangeCurrent: "email_change_current"
        case .emailChangeNew: "email_change_new"
        case .invite: "invite"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Admin.GenerateLink.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case magiclink
        case signup
        case recovery
        case emailChangeCurrent
        case emailChangeNew
        case invite
        case other(String)
    }
}
