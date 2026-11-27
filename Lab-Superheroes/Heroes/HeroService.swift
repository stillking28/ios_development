//
//  HeroService.swift
//  Heroes
//
//  How the data travels:
//  1. `URLSession.shared.dataTask` downloads all.json on a background queue.
//  2. The completion handler (still on the background queue) decodes it with `JSONDecoder` into `[Hero]`.
//  3. `DispatchQueue.main.async` hands the result to the caller on the main thread,
//     because UIKit may only be touched from the main thread.
//

import Foundation

nonisolated enum HeroServiceError: LocalizedError {
    case invalidURL
    case badStatusCode(Int)
    case emptyResponse

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "The address of the heroes list is invalid."
        case .badStatusCode(let code): return "The server answered with status \(code)."
        case .emptyResponse: return "The server sent an empty response."
        }
    }
}

final class HeroService {

    private static let allHeroesAddress = "https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/all.json"

    /// Loads every hero with a single request. `completion` is always called on the main thread.
    func fetchAllHeroes(completion: @escaping @MainActor (Result<[Hero], Error>) -> Void) {
        guard let url = URL(string: Self.allHeroesAddress) else {
            completion(.failure(HeroServiceError.invalidURL))
            return
        }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            let result: Result<[Hero], Error>

            if let error {
                result = .failure(error)
            } else if let httpResponse = response as? HTTPURLResponse, !(200...299).contains(httpResponse.statusCode) {
                result = .failure(HeroServiceError.badStatusCode(httpResponse.statusCode))
            } else if let data {
                result = Result { try JSONDecoder().decode([Hero].self, from: data) }
            } else {
                result = .failure(HeroServiceError.emptyResponse)
            }

            DispatchQueue.main.async {
                completion(result)
            }
        }
        task.resume()
    }

    /// Downloads raw image data. `completion` is always called on the main thread, with `nil` on any failure.
    @discardableResult
    func fetchImageData(from url: URL, completion: @escaping @MainActor (Data?) -> Void) -> URLSessionDataTask {
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            let isSuccess = error == nil && ((response as? HTTPURLResponse)?.statusCode ?? 200) < 400
            let imageData = isSuccess ? data : nil

            DispatchQueue.main.async {
                completion(imageData)
            }
        }
        task.resume()
        return task
    }
}
