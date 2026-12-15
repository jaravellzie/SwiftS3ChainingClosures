//
//  main.swift
//  Chaining Closures
//
//  Created by Aaron Asuncion on 11/14/26.
//

import Foundation

print("Chaining Closures")

struct DataLoader {
    let url: String
    let prepare: () -> Void        // show spinner
    let execute: (String) -> Void  // fetch from url
    let cleanUp: () -> Void        // hide spinner
    let finish: () -> Void         // refresh screen

    func start() {
        prepare()
        execute(url)
        cleanUp()
        finish()
    }
}

let loader = DataLoader(
    url: "https://example.com/users",
    prepare: { print("Showing loading spinner") },
    execute: { url in print("Fetching \(url)") },
    cleanUp: { print("Hiding spinner") },
    finish: { print("Updating the list on screen") }
)

loader.start()
