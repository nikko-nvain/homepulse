import XCTest
import SwiftData
@testable import HomePulse

final class HomePulseTests: XCTestCase {
    func testInvalidAddressesAreRejected() {
        for raw in ["", "   ", "aaa", "ftp://server", "http://", "https://u:p@host", "https://host/#secret"] {
            XCTAssertNil(ConnectionAddressValidator.normalizedAddress(raw, allowHTTP: true), raw)
        }
    }
    func testHTTPRequiresConsentAndHTTPSDoesNot() {
        XCTAssertNil(ConnectionAddressValidator.normalizedAddress("http://192.168.1.10:8765", allowHTTP: false))
        XCTAssertNotNil(ConnectionAddressValidator.normalizedAddress("http://192.168.1.10:8765", allowHTTP: true))
        XCTAssertNotNil(ConnectionAddressValidator.normalizedAddress(" https://nas.home.local ", allowHTTP: false))
    }
    func testMockScenariosKeepServerOnline() {
        let service = MockMonitoringService()
        let healthy = service.snapshot(for: .healthy)
        let critical = service.snapshot(for: .diskCritical)
        XCTAssertEqual(healthy.metrics.resources.map(\.value), [35, 62, 74])
        XCTAssertEqual(critical.metrics.resources.map(\.value), [35, 62, 95])
        XCTAssertEqual(critical.overallStatus, .critical)
        XCTAssertTrue(critical.server.isOnline)
    }
    @MainActor
    func testConnectionSurvivesReopeningDiskContainer() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: folder) }
        let config = ModelConfiguration(url: folder.appendingPathComponent("connections.store"), cloudKitDatabase: .none)
        do {
            let container = try ModelContainer(for: ServerConnection.self, configurations: config)
            let context = ModelContext(container)
            context.insert(ServerConnection(name: "Office Mini PC", address: "http://192.168.1.44:8765", allowHTTP: true))
            try context.save()
        }
        let reopened = try ModelContainer(for: ServerConnection.self, configurations: config)
        let context = ModelContext(reopened)
        let saved = try context.fetch(FetchDescriptor<ServerConnection>())
        XCTAssertEqual(saved.count, 1)
        XCTAssertEqual(saved.first?.name, "Office Mini PC")
        XCTAssertEqual(saved.first?.address, "http://192.168.1.44:8765")
        XCTAssertNil(saved.first?.tokenReference)
    }
}
