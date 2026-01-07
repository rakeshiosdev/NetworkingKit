//
//  NetWorkManagerProtocol.swift
//  NetworkingKit
//
//  Created by Rakesh's MacBook on 07/01/26.
//

import Combine
import Foundation

public protocol NetWorkManagerProtocol {
    func fetchRequest<T: Decodable>(
        url: URL,
        type: T.Type
    ) -> AnyPublisher<T, NetworkError>
}
