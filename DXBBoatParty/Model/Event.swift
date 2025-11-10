//
//  Event.swift
//  DXBBoatParty
//
//  Created by Mohamed Atallah on 09/11/2025.
//
import Foundation
import ParseSwift

struct Event: ParseObject {
    // Required by ParseObject
    var objectId: String?
    var createdAt: Date?
    var updatedAt: Date?
    var ACL: ParseACL?
    var originalData: Data?

    // Custom fields
    var title: String?
    var date: Date?
    var location: String?
    var artistName: String?
    var description: String?
    var coverImage: ParseFile?
}


