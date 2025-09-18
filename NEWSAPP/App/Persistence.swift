//
//  Persistence.swift
//  NEWSAPP
//
//  Created by RAM JI DUBEY on 17/09/25.
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()
    
    let container: NSPersistentContainer
    let context: NSManagedObjectContext
    
    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "NEWSAPP")
        
        if let description = container.persistentStoreDescriptions.first {
            if inMemory {
                description.url = URL(fileURLWithPath: "/dev/null")
            }
            description.shouldMigrateStoreAutomatically = true
            description.shouldInferMappingModelAutomatically = true
        }
        
        container.loadPersistentStores { storeDescription, error in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }
        
        container.viewContext.automaticallyMergesChangesFromParent = true
        context = container.viewContext
    }

    
    func saveArticlesToCoreData(_ articles: [Article]) {
        for article in articles {
            guard let url = article.url else { continue }
            
            let fetchRequest: NSFetchRequest<Item> = Item.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "url == %@", url)
            
            if let existing = try? context.fetch(fetchRequest).first {
                existing.author = article.author
                existing.title = article.title
                existing.desc = article.description
                existing.urlToImage = article.urlToImage
                existing.publishedAt = article.publishedAt
                existing.content = article.content
                existing.sourceId = article.source?.id
                existing.sourceName = article.source?.name
                existing.isBookmarked = article.isBookmarked
            } else {
                let entity = Item(context: context)
                entity.id = article.id
                entity.author = article.author
                entity.title = article.title
                entity.desc = article.description
                entity.url = article.url
                entity.urlToImage = article.urlToImage
                entity.publishedAt = article.publishedAt
                entity.content = article.content
                entity.sourceId = article.source?.id
                entity.sourceName = article.source?.name
                entity.isBookmarked = article.isBookmarked
            }
        }
        
        do {
            try context.save()
            print("Saved/Updated \(articles.count) articles into Core Data")
        } catch {
            print("Failed to save:", error.localizedDescription)
        }
    }
    
    func fetchArticlesFromCoreData() -> [Article] {
        let request: NSFetchRequest<Item> = Item.fetchRequest()
        do {
            let items = try context.fetch(request)
            return items.map { $0.toArticle() }
        } catch {
            print("Core Data fetch error: \(error)")
            return []
        }
    }
    
    func updateEntity(article: Article) {
        let request: NSFetchRequest<Item> = Item.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", article.id)
        request.fetchLimit = 1
        
        do {
            if let entity = try context.fetch(request).first {
                // Update entity fields with new article data
                entity.title = article.title
                entity.author = article.author
                entity.desc = article.description
                entity.url = article.url
                entity.urlToImage = article.urlToImage
                entity.publishedAt = article.publishedAt
                entity.content = article.content
                entity.sourceId = article.source?.id
                entity.sourceName = article.source?.name
                entity.isBookmarked = article.isBookmarked
                
                try context.save()
                context.refresh(entity, mergeChanges: true)
                print("Entity updated \(article.id)")
            } else {
                print("Entity not found with id: \(article.id)")
            }
        } catch {
            print("Failed to update entity: \(error.localizedDescription)")
        }
    }
    
    func fetchEntity(by id: String) -> Article? {
        let request: NSFetchRequest<Item> = Item.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)
        request.fetchLimit = 1
        
        do {
            return try context.fetch(request).first?.toArticle()
        } catch {
            print("Failed to fetch entity with id \(id): \(error.localizedDescription)")
            return nil
        }
    }
}

extension Item {
    func toArticle() -> Article {
        return Article(
            source: Source(id: self.sourceId, name: self.sourceName ?? ""),
            author: self.author,
            title: self.title ?? "",
            description: self.desc,
            url: self.url,
            urlToImage: self.urlToImage,
            publishedAt: self.publishedAt ?? "",
            content: self.content
        )
    }
}
