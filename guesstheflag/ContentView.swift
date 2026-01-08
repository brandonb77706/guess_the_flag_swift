//
//  ContentView.swift
//  guesstheflag
//
//  Created by Brandon Brown on 1/5/26.
//

import SwiftUI

struct ContentView: View {
    @State var countries = ["Estonia", "France", "Germany","Ireland", "Italy","Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State var correctAnswer = Int.random(in: 0...2)
    @State var showingScore = false
    @State private var gameOver = false
    @State private var scoreTitle = ""
    @State private var score: Int = 0
    @State private var questionCount = 0
    var body: some View {
        ZStack{
            RadialGradient(stops: [.init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3), .init(color: Color(red: 0.4, green: 0.15, blue: 0.4), location: 0.3)], center: UnitPoint.top, startRadius: 200, endRadius: 700)
                .ignoresSafeArea()
            
            VStack{
                Spacer()
                Text("Guess the Flag")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                VStack(spacing: 15){
                    VStack{
                        Text("Tap the the flag of ")
                            .foregroundStyle(.secondary)
                            .font(.subheadline.weight(.heavy))
                        
                        Text(countries[correctAnswer])
                            .font(.largeTitle)
                            .fontWeight(.bold)
                    }
                    ForEach(0..<3){ number in Button{
                        //flag was tapped
                        flaggedTapped(number)
                        
                        
                    } label:{
                        Image(countries[number])
                            .clipShape(Capsule())
                            .shadow(radius: 5)
                        
                    }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                
                Spacer()
                Spacer()
                
                Text("Score: \(score)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                    .padding()
                Spacer()
                
            }
            .padding()
        }
        .alert(isPresented: $showingScore) {
            if gameOver {
                return Alert(
                    title: Text(scoreTitle),
                    message: Text("Game Over you  got \(score) / 5"),
                    dismissButton: .default(Text("Play Again")) {
                        resetGame()
                        handleQuestion()
                    }
                )
            } else {
                return Alert(
                    title: Text(scoreTitle),
                    message: Text("Your score is \(score)"),
                    dismissButton: .default(Text("Continue")) {
                        handleQuestion()
                    }
                )
            }
        }
    }
    func flaggedTapped(_ number: Int){
        if number == correctAnswer{
            scoreTitle = "Correct"
            score += 1
            questionCount += 1
        }
        else{
            
            scoreTitle = "Incorrect, answer was flag number:\(correctAnswer + 1)"
            score -= 1
            if score < 0{
                score = 0
            }
            questionCount += 1
        }
        
        
        
        if questionCount == 5{
            gameOver = true
        }
            showingScore = true
        
    }
    
    func handleQuestion(){
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
        
    }
    //reset everything
    func resetGame(){
        questionCount = 0
        score = 0
        scoreTitle = ""
        gameOver = false
        showingScore = false
    }
    
    
}

#Preview {
    ContentView()
}
