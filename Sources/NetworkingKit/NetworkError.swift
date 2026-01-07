//
//  NetworkError.swift
//  NetworkingKit
//
//  Created by Rakesh's MacBook on 07/01/26.
//

import Foundation

public enum NetworkError: Error {
    case inValidURL
    case badResponse
    case decodingFailed
    case unknown
}
