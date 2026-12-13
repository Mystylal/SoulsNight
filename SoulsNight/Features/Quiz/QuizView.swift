//
//  HelloView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct QuizView: View {
    @State private var selectedAnswer: String?
    @Binding var bonusUnlocked: Bool
    @State private var questionIndex: Int = 0
    @State private var isBonusDetailsOpen = false
    private let questions = QuizQuestion.questions
    private var question: QuizQuestion { questions[questionIndex] }
    private var isLastQuestion: Bool { questionIndex == questions.count - 1 }
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack(alignment:.leading, spacing: 16) {
                    Text("Викторина")
                        .font(.largeTitle.bold())
                    
                    VStack(alignment:.leading,spacing: 12) {
                        if let imageName = question.imageName {
                            Image(imageName)
                                .resizable()
                                .scaledToFit()
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        Text(question.text)
                            .font(.title3.weight(.semibold))
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.primary.opacity(0.08), in: RoundedRectangle(cornerRadius: 16)
                    
                    )

                    VStack(spacing: 8) {
                        ForEach(question.answers, id: \.self) { answer in
                            let isCorrect = answer == question.correctAnswer
                            let isSelected = selectedAnswer == answer
                            let answerColor = isCorrect ? Color.green : Color.red

                            Button {
                                withAnimation(.easeOut(duration: 0.2)) {
                                    selectedAnswer = answer
                                    if isCorrect && isLastQuestion {
                                        bonusUnlocked = true
                                    }
                                }
                            } label: {
                                Text(answer)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .buttonStyle(.bordered)
                            .buttonBorderShape(.roundedRectangle(radius: 10))
                            .controlSize(.large)
                            .tint(isSelected ? answerColor : Color.primary)
                            .scaleEffect(isSelected ? 1.02 : 1)
                        }
                    }

                    if let selectedAnswer {
                        let isCorrect = selectedAnswer == question.correctAnswer

                        Text(isCorrect ? "Верно" : "Попробуйте еще раз")
                            .font(.headline)
                            .foregroundStyle(isCorrect ? Color.green : Color.red)

                        if isCorrect && !isLastQuestion {
                            Button {
                                guard !isLastQuestion,
                                      self.selectedAnswer == question.correctAnswer else { return }

                                withAnimation(.easeOut(duration: 0.2)) {
                                    questionIndex += 1
                                    self.selectedAnswer = nil
                                }
                            } label: {
                                Text("Далее")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .buttonBorderShape(.roundedRectangle(radius: 10))
                            .tint(Color.gray)
                            .controlSize(.large)
                        }
                    }

                    if bonusUnlocked {
                        Button {
                            isBonusDetailsOpen = true
                        } label: {
                            Text("Открыть Demon’s Souls")
                                .foregroundStyle(.black)
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .buttonBorderShape(.roundedRectangle(radius: 10))
                        .controlSize(.large)
                        .tint(.gray)
                        .transition(.opacity)
                    }
                }
                .padding(20)
            }
            .navigationDestination(isPresented: $isBonusDetailsOpen) {
                InfoDetails(post: bonusPost)
            }
        }
    }
}

#Preview {
    QuizView(bonusUnlocked: .constant(false))
}
