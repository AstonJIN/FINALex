import Foundation
import Observation
import SwiftUI

@Observable
class AppConfigStore {
    var config: AppConfig = .default
    var isLoading = false
    var lastSaved: Date? = nil

    static let shared = AppConfigStore()

    private let configURL: URL = {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent("AppConfig.json")
    }()

    init() {
        load()
        loadContentFromRAG()
    }

    // MARK: - Load Content from RAG
    func loadContentFromRAG() {
        // 从 RAG 导入的内容填充到配置中
        let importedConfig = ContentImporter.importFromRAG()
        config.subjects = importedConfig
        save()
    }

    // MARK: - Load
    func load() {
        isLoading = true
        defer { isLoading = false }

        guard FileManager.default.fileExists(atPath: configURL.path),
              let data = try? Data(contentsOf: configURL),
              let loaded = try? JSONDecoder().decode(AppConfig.self, from: data)
        else {
            // First launch, use defaults and save
            save()
            return
        }

        withAnimation(.easeInOut(duration: 0.3)) {
            config = loaded
        }
    }

    // MARK: - Save
    func save() {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601

        guard let data = try? encoder.encode(config) else { return }
        try? data.write(to: configURL, options: .atomic)
        lastSaved = Date()
    }

    // MARK: - Refresh
    func refresh() {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            load()
        }
    }

    // MARK: - Reset
    func resetToDefaults() {
        config = .default
        save()
    }

    // MARK: - Export
    func export() -> URL? {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601
        guard let data = try? encoder.encode(config) else { return nil }

        let exportURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("FINALex_config_\(Date().formatted(.dateTime.year().month().day())).json")
        try? data.write(to: exportURL)
        return exportURL
    }

    // MARK: - Import
    func importFrom(url: URL) throws {
        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        config = try decoder.decode(AppConfig.self, from: data)
        save()
        refresh()
    }
}
