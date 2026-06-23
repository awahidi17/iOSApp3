# AI Reflection — Assignment 5

**Course:** MWD3A – iOS Development  
**Assignment:** Assignment 5 — API Navigation App  
**Author:** Ahmad Wahidi  
**Date:** June 2026

---

## 1. How Did You Use AI in This Assignment?

I used AI as a starting point for the networking and model layers, but heavily modified the output to fit what I actually needed for this app. 

For example, when I first asked AI to generate a search service using URLSession and async/await, it gave me a basic single-request implementation that fetched only the search list. I noticed that the AIC search endpoint only returns IDs and titles — not the image IDs or artist details — so I had to understand the two-step pattern (search first, then fetch detail per result) and push back on the AI to restructure it. The final `AICService.swift` reflects that: a `searchArtworks()` function that fans out into individual `fetchArtworkDetail()` calls.

I also asked AI to help me add a Favourites feature. It suggested using `UserDefaults` with JSON encoding, which is a valid approach, but I hadn't covered persistence yet and didn't want to introduce concepts beyond the assignment scope. I chose to keep favourites in-memory (`@Published var favorites: [Artwork]`) instead, which I fully understood and could explain. That was a conscious choice to prioritise comprehension over complexity.

For concepts I hadn't seen in class (like `@EnvironmentObject` for sharing state across tabs), I read Apple's SwiftUI documentation and compared it to what AI generated before using it. I wouldn't commit code I couldn't trace through.

---

## 2. How Did You Understand, Verify, and Adapt the Code?

I tested the app in the Xcode simulator after each major feature was added — not just at the end. This let me catch problems early. The biggest debugging moment was discovering that the AIC API silently returns artworks without `imageId` when called through the search endpoint. My first version showed empty image placeholders for almost every result. Once I traced the data flow through the JSON decoder and inspected the raw API response in a browser, I understood the issue and added the `if detail.imageId != nil` filter in `AICService`.

Another key change: the original AI-generated `ContentView` mixed networking, state, and UI logic into one struct. I split it into `SearchViewModel`, `FavoritesViewModel`, and separate view files. This made each piece easier to test and read. I did this because the TheMet tutorial separated concerns into Services and ViewModels, and I wanted to apply that same pattern intentionally — not just copy it.

I also verified the `CodingKeys` enum manually by comparing my property names against the actual JSON field names from the API docs (`artist_display`, `image_id`, etc.) to make sure decoding would succeed.

---

## 3. What Did You Learn or Got Better At Through This Work?

The concept I feel I genuinely levelled up on is **async/await and how it interacts with the main thread**. Before this assignment I understood that `async` functions could be awaited, but I didn't fully grasp *why* `@MainActor` was needed on the ViewModel. Working through it — and seeing what happens when you update `@Published` properties off the main thread — made it click. SwiftUI's data binding only works on the main thread, so any class that publishes state changes needs to ensure it dispatches back to main. `@MainActor` does that automatically at the class level.

What went well: the MVVM structure made it easy to add the Favourites tab without touching the search logic at all — the `FavoritesViewModel` was completely independent. That felt like a real-world benefit, not just a pattern for the sake of it.

What didn't go as smoothly: managing the two-step API call (search → detail) added latency that I didn't anticipate. With 12 results each making a separate HTTP request, the load time was noticeable. In the next assignment I'd look into using a single `fields=` query on the search endpoint to get everything in one request, or parallelizing the detail fetches using `async let` or a task group.
