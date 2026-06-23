ArtVault — Art Institute of Chicago Explorer
Course: MWD3A – iOS Development

Assignment: Assignment 5 – API Navigation App

Author: Ahmad Wahidi

Platform: iOS 16+

Language: Swift 5 / SwiftUI

IDE: Xcode 15+

Overview
ArtVault is an iOS navigation app that lets visitors search and explore artwork from the Art Institute of Chicago (AIC) collection using the museum's free public REST API. Users can search by artist name or keyword, browse results, view full artwork details, and save favourites.

Features

Live API search — queries the AIC public API using URLSession and async/await
Two-step networking — search returns IDs; a second request fetches full detail per artwork (artist, date, medium, department, image)
Artwork detail view — hero image, gradient overlay, and labelled metadata rows
Favourites tab — save and remove artworks; badge counter updates in real time
Quick-search suggestion chips — tappable keywords on the welcome screen
4 UI states — welcome, loading, error, and results
