public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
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
            isAnonymous: Bool? = nil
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
        }
    }
}
