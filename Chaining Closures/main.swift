//
//  main.swift
//  Chaining Closures
//
//  Created by Aaron Asuncion on 11/14/26.
//

import Foundation

print("Chaining Closures")
print("This pattern (a fixed sequence of steps where the caller supplies the behavior) shows up all over real apps.")
print("1. Loading data from a network (very common in iOS apps)")
print("2. Database work")
func dash() -> Void {
    print("-----")
}
dash()
struct TaskScheduler {
    let prepare: () -> Void
    let execute: () -> Void
    let cleanUp: () -> Void
    let finish: () -> Void
    
    func start() {
        prepare()
        execute()
        cleanUp()
        finish()
    }
}

let scheduler = TaskScheduler(
    prepare: {},
    execute: {},
    cleanUp: {},
    finish: {}
)

let scheduler2 = TaskScheduler (
    prepare:{print("Preparing resources.....")},
    execute: {print("Executing tasks...")},
    cleanUp: {print("Cleaning up resources....")},
    finish: {print("All tasks finished!")}
)

scheduler2.start()
dash()

struct NewTaskScheduler {
    let x:Int
    let prepare: (Int) -> Void
    let execute: (Int) -> Void
    let cleanUp: () -> Void
    let finish: () -> Void
    
    func start() {
        prepare(x)
        execute(x)
        cleanUp()
        finish()
    }
}

let newScheduler = NewTaskScheduler(
    x: 3,
    prepare: { n in print("Preparing \(n) tasks") },
    execute: { n in print("Running \(n) tasks") },
    cleanUp: { print("Cleaning up") },
    finish: { print("Done") }
)

newScheduler.start()
dash()
struct NewerTaskScheduler {
    let x:Int
    let y: Int
    let name: String
    let prepare: (String) -> Void
    let execute: () -> Void
    let cleanUp: () -> Void
    let finish: () -> Void
    
    func start() {
        prepare(name)
        execute()
        cleanUp()
        finish()
    }
}

NewerTaskScheduler(
    x: 4,
    y: 5,
    name: "Hello",
    prepare: {n in print("Preparing \(n)")},
    execute: {print("hello")},
    cleanUp: {print("hello")},
    finish: {print("hello")}
).start()
dash()

