// MIT License — iOSMemoryProbe.swift
// Lightweight utility to measure physical RAM and current iOS Jetsam headroom
// using Apple's public os_proc_available_memory() and ProcessInfo APIs.

import Foundation
import os

public struct iOSMemoryReport: CustomStringConvertible {
    public let physicalMemoryBytes: UInt64
    public let availableHeadroomBytes: Int
    public let osVersion: String
    public let modelIdentifier: String

    public var physicalGB: Double { Double(physicalMemoryBytes) / 1_073_741_824.0 }
    public var availableGB: Double { Double(availableHeadroomBytes) / 1_073_741_824.0 }
    public var usablePercent: Double { physicalGB > 0 ? (availableGB / physicalGB) * 100.0 : 0 }

    public var description: String {
        String(
            format: "%@ (OS %@) — Physical: %.2f GB | Available Headroom: %.2f GB (%.1f%%)",
            modelIdentifier, osVersion, physicalGB, availableGB, usablePercent
        )
    }

    public var markdownRow: String {
        String(
            format: "| `%@` | %@ | %.2f GB | %.2f GB (%.1f%%) |",
            modelIdentifier, osVersion, physicalGB, availableGB, usablePercent
        )
    }
}

public enum iOSMemoryProbe {
    public static func capture() -> iOSMemoryReport {
        let phys = ProcessInfo.processInfo.physicalMemory
        #if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)
        let avail = Int(os_proc_available_memory())
        #else
        let avail = Int(Double(phys) * 0.75)
        #endif
        var sysinfo = utsname()
        uname(&sysinfo)
        let id = withUnsafePointer(to: &sysinfo.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: 1) { String(cString: $0) }
        }
        return iOSMemoryReport(
            physicalMemoryBytes: phys,
            availableHeadroomBytes: avail,
            osVersion: ProcessInfo.processInfo.operatingSystemVersionString,
            modelIdentifier: id
        )
    }
}
