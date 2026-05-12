//
//  MainView.swift
//  CoreDataDemo
//
//  Created by Zubear Nassimi on 2023-10-02.
//

import SwiftUI

struct MainView: View {
    
    @EnvironmentObject var dbHelper : DBHelper
    
    @State private var searchText : String = ""
    
    var body: some View {
        NavigationStack{
            VStack{
                List{
                    ForEach(self.dbHelper.movieList.enumerated().map({$0}),
                            id : \.element.self){ index, movie in
                        
                        NavigationLink{
                            MovieDetailsView(selectedMovieIndex: index).environmentObject(self.dbHelper)
                        }label:{
                            HStack{
                                Text(movie.movieTitle ?? "NA")
                                    .bold()
                                Text("(\(movie.releaseYear))")
                                    
                            }//Hstack
                        }//navigationLink
                    }//ForEach
                    .onDelete(perform: { indexSet in
              
                        for index in indexSet{
                            //perform the change in DB
                            self.dbHelper.deleteMovie(indexToDelete : index)
                        }
                    })//onDelete
                }//list
                .searchable(text: self.$searchText, prompt: "Search by movie title")
                .onChange(of: self.searchText){ _ in
                    
                    if (self.searchText.isEmpty){
                        self.dbHelper.retrieveAllMovies()
                    }else{
                        self.dbHelper.searchMovieByName(searchText: self.searchText)
                    }//if else
                }//.onchange
                
                Button{
                    //sort movies based on rating
                }label: {
                    Image(systemName: "star.fill")
                }//Button
                
                
                
            }//VStack
            .onAppear{
                self.dbHelper.retrieveAllMovies()
            }
            .toolbar{
                ToolbarItem(placement: .navigationBarTrailing){
                    NavigationLink{
                        AddMovieView().environmentObject(self.dbHelper)
                    }label: {
                        Image(systemName: "plus.app")
                    }//navigationLink
                }//toolbarItem
                
                ToolbarItem(placement: .navigationBarTrailing){
                    Button{
                        //sort based on year
                    }label: {
                        Image(systemName: "star.fill")
                    }//navigationLink2
                }//toolbarItem2
            }//toolbar
            .navigationTitle("Movie Collection")
            .navigationBarTitleDisplayMode(.inline)
        }//navigation Stack
    }//body
}//struct

#Preview {
    MainView().environmentObject((DBHelper)
        .getInstance())
}//preview
