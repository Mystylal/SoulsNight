//
//  QuizQuestion.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 03.12.2026.
//

struct QuizQuestion {
    let text: String
    let answers: [String]
    let correctAnswer: String
    let imageName: String?
    
    static let questions: [QuizQuestion] = [
        QuizQuestion(
            text:"В какой игре охотник исследует город Ярнам?",
            answers: ["Dark Souls III", "Bloodborne", "Elden Ring"],
            correctAnswer:"Bloodborne",
            imageName:"yharnam"
        ),
        QuizQuestion(
            text:"В какой игре действие происходит в Междуземье?",
            answers: ["Elden Ring", "Bloodborne", "Dark Souls III"],
            correctAnswer:"Elden Ring",
            imageName:nil
        ),
        QuizQuestion(
            text:"В какой игре главный герой однорукий синоби?",
            answers: ["Lies of P", "Sekiro: Shadows Die Twice", "Elden Ring"],
            correctAnswer:"Sekiro: Shadows Die Twice",
            imageName:nil
        )
    ]
}
