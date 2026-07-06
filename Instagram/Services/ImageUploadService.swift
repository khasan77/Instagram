//
//  ImageUploadService.swift
//  Instagram
//
// Единственное место, которое знает о загрузке изображений на Cloudinary.
//

import Foundation

final class ImageUploadService {

    static let shared = ImageUploadService()
    private init() {}

    func upload(imageData: Data, completion: @escaping (Result<String, Error>) -> Void) {
        let cloudName = "dzifwiow8"
        let uploadPreset = "caipzzfk"
        let url = URL(string: "https://api.cloudinary.com/v1_1/\(cloudName)/image/upload")!

        var request = URLRequest(url: url, cachePolicy: .useProtocolCachePolicy, timeoutInterval: 60)
        request.httpMethod = "POST"

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")

        var body = Data()
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"upload_preset\"\r\n\r\n".data(using: .utf8)!)
        body.append("\(uploadPreset)\r\n".data(using: .utf8)!)
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"file\"; filename=\"post.jpg\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
        body.append(imageData)
        body.append("\r\n--\(boundary)--\r\n".data(using: .utf8)!)
        request.httpBody = body

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error {
                completion(.failure(error))
                return
            }
            guard let data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let secureUrl = json["secure_url"] as? String else {
                completion(.failure(NSError(
                    domain: "Cloudinary",
                    code: -1,
                    userInfo: [NSLocalizedDescriptionKey: "Не удалось получить URL"]
                )))
                return
            }
            completion(.success(secureUrl))
        }.resume()
    }
}
