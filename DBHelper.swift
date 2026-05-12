//
//  DBHelper.swift
//  CoreDataDemo
//
//  Created by Zubear Nassimi on 2023-09-28.
//

import Foundation
import CoreData

class DBHelper: ObservableObject{
    
    @Published var movieList = [Movie]()
    
    //singleton design pattern - only one instance of the class is created throughout the app lifecycle
    
    private static var shared : DBHelper?
    private var moc : NSManagedObjectContext
    
    private let ENTITY_NAME = "Movie"
    private let ATTRIBUTE_TITLE = "movieTitle"
    private let ATTRIBUTE_HOUSE = "productionHouse"
    private let ATTRIBUTE_IN_THEATER = "inTheater"
    private let ATTRIBUTE_RUN_TIME = "runtime"
    private let ATTRIBUTE_YEAR = "releaseYear"
    private let ATTRIBUTE_RATING = "rating"
    
    static func getInstance() -> DBHelper {
        
        if (self.shared == nil){
            self.shared = DBHelper(context: PersistenceController.preview.container.viewContext)
        }//if
        
        return self.shared!
    }//function getInstance
    
    private init(context : NSManagedObjectContext){ //make private to implement singleton design pattern
        self.moc = context
    }//init
    
    func insertMovie(title: String, prodHouse: String, inTheater : Bool, rating : Float, runningTime : Int, releaseYear : Int){
        
        do{
            
            var newMovie = NSEntityDescription.insertNewObject(forEntityName: self.ENTITY_NAME, into: self.moc) as! Movie
            
            newMovie.id = UUID()
            newMovie.movieTitle = title
            newMovie.inTheater = inTheater
            newMovie.productionHouse = prodHouse
            newMovie.rating = rating
            newMovie.releaseYear = Int16(releaseYear)
            newMovie.runTime = Int16(runningTime)
            
            if self.moc.hasChanges{
                try self.moc.save()
                
                print(#function, "Successfully saved record : title - \(title)")
            }
            
        }catch let err as NSError{
            print(#function, "Unable to insert : \(err)")
        }//do catch
    }//insert Movie
    
    func updateMovie(){
        do{
            if self.moc.hasChanges{
                try self.moc.save()
                
                print(#function, "Movie Info updated successfully")
            }
        }catch let err as NSError{
            print(#function, "Unable to update : \(err)")
        }//do catch
    }//function update
    
    func deleteMovie(indexToDelete : Int){
        do{
            print(#function, "Trying to delete : \(self.movieList[indexToDelete].movieTitle)")
            
            let objToDelete = self.movieList[indexToDelete]   //reference type
            let title = self.movieList[indexToDelete].movieTitle //string is copied
            self.moc.delete(objToDelete)
            
            if self.moc.hasChanges{
                try self.moc.save()
            }
            //commit changes
//            try self.moc.save()
            
            print(#function, "Successfuly deleted : \(objToDelete.movieTitle)")
            print(#function, "Successfuly deleted : \(title)")
            
        }catch let err as NSError{
            print(#function, "Unable to retrieve all records : \(err)")
        }//do catch}
    }//functionDeleteMovie
    
    func searchMovieByName(searchText : String){
        let fetchRequest = NSFetchRequest<Movie>(entityName: self.ENTITY_NAME)
        
        //title start with
//        let predicateTitle = NSPredicate(format: "\(self.ATTRIBUTE_TITLE) BEGINSWITH %@", searchText as CVarArg)
//        fetchRequest.predicate = predicateTitle
        
        //exact same title
//        let predicateTitle = NSPredicate(format: "\(self.ATTRIBUTE_TITLE) LIKE %@", searchText as CVarArg)
//        fetchRequest.predicate = predicateTitle
        
        //title contains given text
//        let predicateTitle = NSPredicate(format: "\(self.ATTRIBUTE_TITLE) CONTAINS %@", searchText as CVarArg)
//        fetchRequest.predicate = predicateTitle
        
        //title contains given text with case insensitive using [c]
        let predicateTitle = NSPredicate(format: "\(self.ATTRIBUTE_TITLE) CONTAINS[c] %@", searchText as CVarArg)
        fetchRequest.predicate = predicateTitle
        
        do{
            let result = try self.moc.fetch(fetchRequest)
            print(#function, "result received from searchMovieByName90. Total records: \(result.count)")
            
            self.movieList = result
            
//            if (result.count > 0){
//                self.movieList = result
//            }else{
//                print(#function, "There are no (matching) records in DB")
//            }
            
        }catch let err as NSError{
            print(#function, "Unable to retrieve movie by name : \(err)")
        }//do catch
    }//function searchMovieByName
    
    func retrieveAllMovies(){
        
        let fetchRequest = NSFetchRequest<Movie>(entityName: self.ENTITY_NAME)
        
        fetchRequest.sortDescriptors = [NSSortDescriptor(key: self.ATTRIBUTE_TITLE, ascending: true)]
        
//        let titleValue = "T"
//        let predicateTitle = NSPredicate(format: "\(self.ATTRIBUTE_TITLE) BEGINSWITH %@", titleValue as CVarArg)
//        fetchRequest.predicate = predicateTitle
        
        do{
            
            let result = try self.moc.fetch(fetchRequest)
            print(#function, "result received from retrieveAllMovies. Total records: \(result.count)")
            
            if (result.count > 0){
                //perform operation on retrieved records
                print(#function, "result : \(result)")
                
                //creating ref to database result objects
                self.movieList = result
                
                //to get a local copy of result, not recommended
//                for resObj in result{
//                    //create a new object, copy existing value, add the object to movieList
//                    self.movieList.append(Movie(resObj.movieTitle,resObj.productionHouse))
//                }
                
                for mv in result{
                    print(#function, "Movie Title : \(mv.movieTitle)")
                }
                
            }else{
                print(#function, "There are no (matching) records in DB")
            }
            
        }catch let err as NSError{
            print(#function, "Unable to retrieve all records : \(err)")
        }//do catch
    }// function retrieve all movies
}//class

//extension Movie{
//    @NSManagedObject
//    convenience init(title : String, house : String){
//        
//    }
//    
//}
