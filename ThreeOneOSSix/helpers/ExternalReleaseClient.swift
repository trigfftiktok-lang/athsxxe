import Foundation
import CryptoKit

struct ExternalReleaseSettings: Decodable {
    let releaseKey: String
    let clientId: String
    let displayName: String
    let autoDetect: Bool
    let maintenanceEnabled: Bool
    let maintenanceMessage: String
    let updatedAt: String?
}

struct ExternalReleaseAsset: Decodable, Identifiable, Hashable {
    let id: Int
    let mode: String
    let buttonName: String
    let fileName: String
    let contentType: String
    let sizeBytes: Int
    let sha256: String
    let enabled: Bool
    let downloadUrl: String
    let createdAt: String?
    let updatedAt: String?
}

struct ExternalReleaseManifest: Decodable {
    let ok: Bool
    let release: ExternalReleaseSettings
    let modes: [String: [ExternalReleaseAsset]]

    var enabledAssets: [ExternalReleaseAsset] {
        modes.values.flatMap { $0 }.filter(\.enabled)
    }
}

enum ExternalReleaseClientError: Error {
    case invalidManifest
    case invalidAssetURL
    case httpStatus(Int)
    case invalidResponse
    case integrityMismatch
    case oversizedAsset
}

enum ExternalReleaseClient {
    static let baseURL = URL(string: "https://athcheat.shop")!
    static let manifestURL = baseURL.appendingPathComponent("api/external/manifest")
    static let maxAssetBytes = 750 * 1024

    static func fetchManifest() async throws -> ExternalReleaseManifest {
        var request = URLRequest(url: manifestURL)
        request.cachePolicy = .reloadIgnoringLocalCacheData
        request.timeoutInterval = 20
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse else {
            throw ExternalReleaseClientError.invalidResponse
        }
        guard (200..<300).contains(http.statusCode) else {
            throw ExternalReleaseClientError.httpStatus(http.statusCode)
        }
        let manifest = try JSONDecoder().decode(ExternalReleaseManifest.self, from: data)
        guard manifest.ok,
              manifest.release.clientId == "ATH-EXTERNAL",
              manifest.release.autoDetect else {
            throw ExternalReleaseClientError.invalidManifest
        }
        return manifest
    }

    static func download(_ asset: ExternalReleaseAsset) async throws -> Data {
        guard let url = URL(string: asset.downloadUrl, relativeTo: baseURL)?.absoluteURL else {
            throw ExternalReleaseClientError.invalidAssetURL
        }
        var request = URLRequest(url: url)
        request.cachePolicy = .reloadIgnoringLocalCacheData
        request.timeoutInterval = 60
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse else {
            throw ExternalReleaseClientError.invalidResponse
        }
        guard (200..<300).contains(http.statusCode) else {
            throw ExternalReleaseClientError.httpStatus(http.statusCode)
        }
        guard data.count <= maxAssetBytes else {
            throw ExternalReleaseClientError.oversizedAsset
        }
        let digest = SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
        guard digest.caseInsensitiveCompare(asset.sha256) == .orderedSame else {
            throw ExternalReleaseClientError.integrityMismatch
        }
        return data
    }
}
