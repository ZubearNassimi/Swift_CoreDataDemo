//
//  MovieDetailsView.swift
//  CoreDataDemo
//
//  Created by Zubear Nassimi on 2023-10-05.
//

import SwiftUI

struct MovieDetailsView: View {
    
    @EnvironmentObject var dbHelper: DBHelper
    var selectedMovieIndex: Int = -1
    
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
//        Text("\(self.dbHelper.movieList[selectedMovieIndex].movieTitle ?? "NA")")
//        Text("\(self.dbHelper.movieList[selectedMovieIndex].productionHouse ?? "NA")")
        
        VStack{
            Text("Change as needed")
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
                self.updateMovie()
                
                
                //otherwise, show appropriate message to user for data correction
                
            }label:{
                Text("Update/Save Info")
                    .font(.title2)
            }
            .buttonStyle(.borderedProminent)
            
        }//Vstack
        .onAppear(){
            //show existing movie info on the form
            self.title = self.dbHelper.movieList[selectedMovieIndex].movieTitle ?? "NA"
            self.productionHouse = self.dbHelper.movieList[selectedMovieIndex].productionHouse ?? "NA"
            self.tfRunTime = "\(self.dbHelper.movieList[selectedMovieIndex].runTime)"
            self.tfReleaseYear = "\(self.dbHelper.movieList[selectedMovieIndex].releaseYear)"
            self.rating = self.dbHelper.movieList[selectedMovieIndex].rating
            self.inTheater = self.dbHelper.movieList[selectedMovieIndex].inTheater
        }
        .navigationTitle("Movie Details")
        .navigationBarTitleDisplayMode(.inline)
    }//body
    private func updateMovie(){
        
        //update the object with new details
        self.dbHelper.movieList[selectedMovieIndex].movieTitle = self.title
        self.dbHelper.movieList[selectedMovieIndex].productionHouse = self.productionHouse
        self.dbHelper.movieList[selectedMovieIndex].releaseYear = Int16(self.releaseYear)
        self.dbHelper.movieList[selectedMovieIndex].runTime = Int16(self.runTime)
        self.dbHelper.movieList[selectedMovieIndex].rating = self.rating
        self.dbHelper.movieList[selectedMovieIndex].inTheater = self.inTheater
        
        //save to DB
        self.dbHelper.updateMovie()
    }
}//struct

//#Preview {
//    MovieDetailsView().environmentObject((DBHelper)
//        .getInstance())
//}
