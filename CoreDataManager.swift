//
//  CoreDataManager.swift
//  FitMe
//
//  Created by Jake McIntosh on 11/19/25.
//

import CoreData

class CoreDataManager{
    static let shared = CoreDataManager()
    
    let persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "CalorieTracker")
        container.loadPersistentStores{ (storeDescription, error) in
            if let error = error {
                fatalError("Unresolved Error \(error)")
            }
        }
        return container
        
    }()
    
    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    func saveContext (){
        if context.hasChanges{
            do{
                try context.save()
            }catch{
                fatalError("Unresolved error \(error)")
            }
        }
    }
}
