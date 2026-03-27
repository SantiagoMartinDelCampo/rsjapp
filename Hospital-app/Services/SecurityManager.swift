import Foundation
import CryptoKit

final class SecurityManager {

    static let shared = SecurityManager()

    private let keyTag = "com.realsanjose.hospital-app.encryption-key"

    private init() {}

    // MARK: - Symmetric Key Management

    /// Retrieves or creates the app's encryption key stored in the Keychain
    func getOrCreateKey() -> SymmetricKey {
        if let existingKeyData = KeychainService.shared.read(key: keyTag) {
            return SymmetricKey(data: existingKeyData)
        }

        let newKey = SymmetricKey(size: .bits256)
        let keyData = newKey.withUnsafeBytes { Data($0) }
        KeychainService.shared.save(key: keyTag, data: keyData)
        return newKey
    }

    // MARK: - Encryption (AES-GCM)

    func encrypt(_ data: Data) throws -> Data {
        let key = getOrCreateKey()
        let sealedBox = try AES.GCM.seal(data, using: key)
        guard let combined = sealedBox.combined else {
            throw SecurityError.encryptionFailed
        }
        return combined
    }

    func decrypt(_ data: Data) throws -> Data {
        let key = getOrCreateKey()
        let sealedBox = try AES.GCM.SealedBox(combined: data)
        return try AES.GCM.open(sealedBox, using: key)
    }

    // MARK: - Convenience for Codable

    func encryptObject<T: Encodable>(_ object: T) throws -> Data {
        let jsonData = try JSONEncoder().encode(object)
        return try encrypt(jsonData)
    }

    func decryptObject<T: Decodable>(_ type: T.Type, from data: Data) throws -> T {
        let decryptedData = try decrypt(data)
        return try JSONDecoder().decode(type, from: decryptedData)
    }

    // MARK: - Data Hashing

    func hash(_ string: String) -> String {
        let data = Data(string.utf8)
        let digest = SHA256.hash(data: data)
        return digest.compactMap { String(format: "%02x", $0) }.joined()
    }
}

enum SecurityError: LocalizedError {
    case encryptionFailed
    case decryptionFailed
    case keyNotFound

    var errorDescription: String? {
        switch self {
        case .encryptionFailed: return "No se pudo encriptar los datos."
        case .decryptionFailed: return "No se pudo desencriptar los datos."
        case .keyNotFound: return "Clave de encriptación no encontrada."
        }
    }
}
