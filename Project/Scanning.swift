//
//  Scanning.swift
//  Project
//
//  Created by Student on 2026-06-06.
//

import Foundation

import SwiftUI
import Vision
import UIKit
import SwiftData

struct Scanning {
    
    @Query(sort: \BudgetCategory.name) private var budgetCategories: [BudgetCategory]
        
    // https://developer.apple.com/documentation/vision/recognizing-text-in-images
    func getReceiptInfo(image: UIImage) {
        // Get the CGImage on which to perform requests.
//        guard let cgImage = UIImage(named: "snapshot")?.cgImage else { return }
        guard let cgImage = image.cgImage else { return }


        // Create a new image-request handler.
        let requestHandler = VNImageRequestHandler(cgImage: cgImage)


        // Create a new request to recognize text.
        let request = VNRecognizeTextRequest(completionHandler: recognizeTextHandler)


        do {
            // Perform the text-recognition request.
            try requestHandler.perform([request])
        } catch {
            print("Unable to perform the requests: \(error).")
        }
    }
    // brr
    func recognizeTextHandler(request: VNRequest, error: Error?) {
        guard let observations =
                request.results as? [VNRecognizedTextObservation] else {
            return
        }
        let recognizedStrings = observations.compactMap { observation in
            // Return the string of the top VNRecognizedText instance.
            return observation.topCandidates(1).first?.string
        }
        
        let formatedString = recognizedStrings.joined(separator: "\n")
        
        // Process the recognized strings.
        print(formatedString)
        
        let budgetOptions = getBudgetCategoryNames(budgetCategories: budgetCategories)
        
        // put task to run at same time
        Task {
            await processReceiptText(
                text:
        """
        RECEIPT OCR TEXT

        \(formatedString)

        AVAILABLE BUDGET CATEGORIES

        \(budgetOptions.joined(separator: "\n"))

        Use only the budget category names listed above.

        If no category matches an item, return an empty string "".

        Do not return nil or null.
        """
            )
        }
    }
    
    // https://developer.apple.com/documentation/foundationmodels/prompting-an-on-device-foundation-model
    // use the ai to get info
    func processReceiptText(text: String) async {

        let instructions = """
        Extract only the merchant name from the receipt.

        Rules:
        - Return only the business/merchant name.
        - Ignore dates, totals, taxes, items, addresses, phone numbers, and all other receipt data.
        - Correct obvious OCR mistakes when possible.
        """

        let session = LanguageModelSession(instructions: instructions)

        do {
            let response: LanguageModelSession.Response<ReceiptInfo> =
                try await session.respond(
                    to: text,
                    generating: ReceiptInfo.self
                )

            print(response.content.merchantName)

        } catch {
            print("ai error: \(error)")
        }
    }
    
}
 
import FoundationModels

@Generable
struct ReceiptInfo {
    @Guide(description: "The merchant name on the receipt")
    let merchantName: String
}
