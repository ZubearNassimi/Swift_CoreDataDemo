//
//  AddMovieView.swift
//  CoreDataDemo
//
//  Created by Zubear Nassimi on 2023-09-28.
//

import SwiftUI
//import CoreData

struct AddMovieView: View {
    
    @EnvironmentObject var dbHelper : DBHelper
    @Environment(\.dismiss) var dismiss
    
    @State private var title: String = ""
    @State private var productionHouse : String = ""
    @State private var tfRunTime : String = ""
    @State private var tfReleaseYear : String = ""
    @State private var inTheater : Bool = false
    @State private var rating : Float = 1.0
    
    private var runTime : Int {
        return Int(self.tfRunTime) ?? 0
    }
    
    private var releaseYear : Int {
        return Int(self.tfReleaseYear) ?? 0
    }
    
    var body: some View {
        VStack{
            Text("Movie Information")
                .bold()

            HStack{
                TextField("Title", text: self.$title)
                    .font(.title3)
                    .textFieldStyle(.roundedBorder)
                    .padding()
            }
            HStack{
                TextField("Production House", text: self.$productionHouse)
                    .font(.title3)
                    .textFieldStyle(.roundedBorder)
                    .padding()
            }
            HStack{
                TextField("Run Time (minutes)", text: self.$tfRunTime)
                    .font(.title3)
                    .textFieldStyle(.roundedBorder)
                    .padding()
            }
            HStack{
                TextField("Release Year (YYYY)", text: self.$tfReleaseYear)
                    .font(.title3)
                    .textFieldStyle(.roundedBorder)
                    .padding()
            }
            HStack{
                Toggle("In theater now ?", isOn: self.$inTheater)
                    .padding()
            }
            HStack{
                Spacer()
            }
            
            Text("Rating : ")
            
            HStack{
                Slider(value: self.$rating, in: 1...10, step: 0.5)
                    .padding()
            }
        
            Spacer()
            
            Button{
                /*
                 Task - perform data validation
                 1. Title is not empty
                 2. Run time is 0 to 240 minutes
                 3. Release year is 4 digited year
                 */
                
                //if all the data is valied, save the movie in DB
                self.addMovie()
                
                
                //otherwise, show appropriate message to user for data correction
                
            }label:{
                Text("Add Movie")
                    .font(.title2)
            }
            .buttonStyle(.borderedProminent)
            
        }//Vstack
    }//body
    
    private func addMovie(){
        
        //create movie entity
//        let m1 = Movie()
//        
//        m1.id = UUID()
//        m1.movieTitle = self.title
//        m1.productionHouse = self.productionHouse
//        m1.inTheater = self.inTheater
//        m1.rating = self.rating
//        m1.releaseYear = Int16(self.releaseYear)
//        m1.runTime = Int16(self.rating)
//        
        //save to DB
        self.dbHelper.insertMovie(title: self.title, prodHouse: self.productionHouse, inTheater: self.inTheater, rating: self.rating, runningTime: self.runTime, releaseYear: self.releaseYear)
        
        //go back to previous screen
        dismiss()
    }//function
}//struct

#Preview {
    AddMovieView().environmentObject((DBHelper)
        .getInstance())
}//preview
