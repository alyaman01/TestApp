//
//  ContentView.swift
//  TestApp
//
//  Created by macbook on 12/09/25.
//

import SwiftUI

struct Question{
    let text:String
    let option:[String]
    let correctAnswer:String
}

struct ContentView: View {
    
    @State private var StartQuiz = false
    
    var body: some View {
            NavigationStack{
                VStack(spacing:20) {
                    Text("Python Test!")
                        .font(.largeTitle)
                        .bold()
                    
                    
                    Text("Test Your Knowledge")
                        .font(.title3)
                        .foregroundColor(.gray)
                    
                    
                    Button(action:{
                        StartQuiz = true
                    }){
                        Text("Start")
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth:.infinity)
                            .background(Color.blue)
                            .cornerRadius(10)
                            .padding(.horizontal)
                    }
                    Spacer()
                }
                .navigationDestination(isPresented:$StartQuiz){
                    QuizView()
                }
                .padding()
            }
        }
    }
struct QuizView:View{
    
    let questions:[Question] = [
        Question(text:"What is Python",option:["A type of snake","A high-level interpreted programming language","A web browser","A database"],correctAnswer:"A high-level, interpreted programming language"),
        Question(text:"How do you create a variable in Python",option:["int x := 10","x = 10","var x = 10;","let x = 10"],correctAnswer:"x = 10"),
        Question(text:"Which of these are Python data types",option:["int, float, str, bool","integer, decimal, string, logical","number, word, letter","array, list, map"],correctAnswer:"int, float, str, bool")
    ]
    @State private var currentIndex = 0
    @State private var selectedAnswer = " "
    @State private var score = 0
    @State private var showResult = false
    
    
    var body: some View{
        VStack(spacing: 20){
            Text("Question \(currentIndex + 1)/ \(questions.count)")
                .font(.headline)
                .padding(.top)
            
            Text(questions[currentIndex].text)
                .font(.title2)
                .bold()
                .multilineTextAlignment(.center)
                .padding()
            
            ForEach(questions[currentIndex].option,id: \.self){ option in
                Button(action: {
                    selectedAnswer = option
                }){
                    Text(option)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth:.infinity)
                        .background(selectedAnswer == option ? Color.green : Color.blue )
                        .cornerRadius(10)
                        .padding(.horizontal)
                    
                }
            }
            Button(action:{
                checkAnswer()
            }){
                Text("Next")
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth:.infinity)
                    .background(Color.green)
                    .cornerRadius(10)
                    .padding(.horizontal)
            }
            Spacer()
            
        }
        .navigationDestination(isPresented:$showResult){
            ResultView(score:score, total:questions.count)
        }
        
        
    }
    
    
    func checkAnswer(){
        if selectedAnswer == questions[currentIndex].correctAnswer{
            score += 1
        }
        selectedAnswer = " "
        
        if currentIndex + 1 < questions.count{
            currentIndex += 1
        } else{
            showResult = true
        }
    }
}

struct ResultView:View{
    let score:Int
    let total:Int
    
    
    var body: some View{
        VStack(spacing:30){
            Text("Quiz Completed!")
                .font(.largeTitle)
                .foregroundColor(.green)
            
            Text("your Score:\(score)/ \(total)")
                .font(.title2)
                .foregroundColor(.green)
            
            Spacer()
        }
        .padding()
    }
}



struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
