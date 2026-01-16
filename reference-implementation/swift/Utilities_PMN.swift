//
// Utilities_PMN.swift
// PMN Reference Implementation
//

import Foundation
import CoreData

class Utilities_PMN {

    // MARK: - Serialize (Export)

    static func makeAccountDataText(
        name: String?,
        id: String?,
        password: String?,
        mail: String?,
        memo: String?,
        categoryName: String?
    ) -> String {

        var str = ""

        if let v = name, !v.isEmpty {
            str += String(format: Constants_PMN.BACKUP_FORMAT,
                          Constants_PMN.RAWNAME_NAME, v)
        }
        if let v = id, !v.isEmpty {
            str += String(format: Constants_PMN.BACKUP_FORMAT,
                          Constants_PMN.RAWNAME_ID, v)
        }
        if let v = password, !v.isEmpty {
            str += String(format: Constants_PMN.BACKUP_FORMAT,
                          Constants_PMN.RAWNAME_PASSWORD, v)
        }
        if let v = mail, !v.isEmpty {
            str += String(format: Constants_PMN.BACKUP_FORMAT,
                          Constants_PMN.RAWNAME_MAIL, v)
        }
        if let v = memo, !v.isEmpty {
            str += String(format: Constants_PMN.BACKUP_FORMAT,
                          Constants_PMN.RAWNAME_MEMO, v)
        }

        let cat = categoryName ?? NSLocalizedString("unCategorized", comment: "")
        str += String(format: Constants_PMN.BACKUP_FORMAT,
                      Constants_PMN.RAWNAME_CATEGORY, cat)

        return str
    }

    // MARK: - Header

    static func makeHeader(appName: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = Constants_PMN.DATE_FORMAT
        let now = formatter.string(from: Date())

        return String(format: Constants_PMN.BACKUP_HEADER_TEMPLATE,
                      appName, now) + "\n"
    }

    // MARK: - Deserialize (Import)

    static func importPMNText(text: String) -> [[String: String]] {

        let lines = text.components(separatedBy: "\n")

        let pattern = "^・(.+?)：(.+)$"
        let regex = try? NSRegularExpression(pattern: pattern, options: [])

        var records: [[String: String]] = []
        var current: [String: String] = [:]

        for line in lines {

            if let result = regex?.firstMatch(in: line,
                                              options: [],
                                              range: NSRange(location: 0, length: line.count)) {

                let ns = line as NSString
                let key = ns.substring(with: result.range(at: 1))
                let val = ns.substring(with: result.range(at: 2))

                // logical record boundary
                if current[key] != nil {
                    if current["name"] != nil {
                        records.append(current)
                    }
                    current = [:]
                }

                current[key] = val

            } else if current[Constants_PMN.RAWNAME_MEMO] != nil {

                if line == Constants_PMN.DELIMITER.trimmingCharacters(in: .newlines) {
                    continue
                }

                current[Constants_PMN.RAWNAME_MEMO]! += "\n" + line
            }
        }

        if current["name"] != nil {
            records.append(current)
        }

        return records
    }
}