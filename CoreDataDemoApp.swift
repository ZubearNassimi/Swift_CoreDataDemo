//
//  CoreDataDemoApp.swift
//  CoreDataDemo
//
//  Created by Zubear Nassimi on 2023-09-28.
//

import SwiftUI

@main
struct CoreDataDemoApp: App {
//    let persistenceController = PersistenceController.shared
    
    let dbHelper = DBHelper.getInstance()
  

    var body: some Scene {
        WindowGroup {
//            ContentView()
//                .environment(\.managedObjectContext, persistenceController.container.viewContext)
            
//            AddMovieView().environmentObject(self.dbHelper)
            
            MainView().environmentObject(self.dbHelper)

        }//windowGroup
    }//body
}//struct
