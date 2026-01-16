//
// Constants_PMN.swift
// PMN Reference Implementation
//

import Foundation

struct Constants_PMN {

    // Delimiter line
    static let DELIMITER: String = "------------------------------------\n"

    // Backup line format
    static let BACKUP_FORMAT: String = "・%@：%@\n"

    // Raw label names (localized)
    static let RAWNAME_NAME: String = NSLocalizedString("account_rawName_name", comment: "")
    static let RAWNAME_ID: String = NSLocalizedString("account_rawName_id", comment: "")
    static let RAWNAME_PASSWORD: String = NSLocalizedString("account_rawName_password", comment: "")
    static let RAWNAME_MAIL: String = NSLocalizedString("account_rawName_mail", comment: "")
    static let RAWNAME_MEMO: String = NSLocalizedString("account_rawName_memo", comment: "")
    static let RAWNAME_CATEGORY: String = NSLocalizedString("account_rawName_category", comment: "")

    // Header template
    static let BACKUP_HEADER_TEMPLATE: String =
        NSLocalizedString("backup_text_header", comment: "")

    // Date format
    static let DATE_FORMAT: String = "yyyy-MM-dd HH:mm:ss"
}