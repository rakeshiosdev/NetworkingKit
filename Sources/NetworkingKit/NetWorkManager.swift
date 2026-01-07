//
//  NetWorkManager.swift
//  NetworkingKit
//
//  Created by Rakesh's MacBook on 07/01/26.
//

import Combine
import Foundation

public final class NetWorkManager: NetWorkManagerProtocol {

    public init() {}

    public func fetchRequest<T: Decodable>(
        url: URL,
        type: T.Type
    ) -> AnyPublisher<T, NetworkError> {

        URLSession.shared.dataTaskPublisher(for: url)
            .tryMap { data, response in
                guard
                    let httpResponse = response as? HTTPURLResponse,
                    (200...299).contains(httpResponse.statusCode)
                else {
                    throw NetworkError.badResponse
                }

                guard !data.isEmpty else {
                    throw NetworkError.unknown
                }

                return data
            }
            .decode(type: type.self, decoder: JSONDecoder())
            .mapError { error in
                switch error {
                case is URLError:
                    return .inValidURL
                case is DecodingError:
                    return .decodingFailed
                case let networkError as NetworkError:
                    return networkError
                default:
                    return .unknown
                }
            }
            .eraseToAnyPublisher()
    }
}
