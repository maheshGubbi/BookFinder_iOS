//
//  NetworkMonitor.swift
//  BookFinder
//
//  Created by MaheshGubbi on 12/09/25.
//

import Foundation
import Network
import Combine

final class NetworkMonitor {
    static let shared = NetworkMonitor()
    
    private let monitor: NWPathMonitor
    private let queue = DispatchQueue(label: "NetworkMonitorQueue")
    
    // Published connectivity state
    @Published private(set) var isConnected: Bool = true
    
    private init() {
        monitor = NWPathMonitor()
        monitor.pathUpdateHandler = { [weak self] path in
            let status = path.status == .satisfied
            DispatchQueue.main.async {
                self?.isConnected = status
                print("📡 Network status changed: \(status ? "Online ✅" : "Offline ❌")")
            }
        }
        monitor.start(queue: queue)
    }
}

