//  SearchView.swift — Main search screen with 4 states: welcome, loading, error, results
import SwiftUI

struct SearchView: View {
    @StateObject private var vm = SearchViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                // Dark violet background
                LinearGradient(
                    colors: [Color(red: 0.08, green: 0.04, blue: 0.22),
                             Color(red: 0.12, green: 0.06, blue: 0.32)],
                    startPoint: .top, endPoint: .bottom
                ).ignoresSafeArea()

                VStack(spacing: 0) {
                    headerView
                    searchBar.padding(.horizontal).padding(.bottom, 12)
                    contentArea
                }
            }
            .navigationBarHidden(true)
        }
    }

    // MARK: Header
    private var headerView: some View {
        VStack(spacing: 4) {
            HStack {
                Image(systemName: "building.columns.fill").font(.title2).foregroundColor(.orange)
                Text("ArtVault").font(.largeTitle).fontWeight(.heavy).foregroundColor(.white)
            }
            Text("Art Institute of Chicago")
                .font(.subheadline).foregroundColor(.white.opacity(0.55)).tracking(1.5)
        }
        .padding(.top, 24).padding(.bottom, 16)
    }

    // MARK: Search bar + Go button
    private var searchBar: some View {
        HStack(spacing: 10) {
            HStack {
                Image(systemName: "magnifyingglass").foregroundColor(.white.opacity(0.5))
                TextField("", text: $vm.searchText,
                          prompt: Text("Search artist or keyword...").foregroundColor(.white.opacity(0.4)))
                    .foregroundColor(.white)
                    .submitLabel(.search)
                    .onSubmit { Task { await vm.search() } }
                if !vm.searchText.isEmpty {
                    Button {
                        vm.searchText = ""
                        vm.artworks = []
                        vm.errorMessage = nil
                    } label: {
                        Image(systemName: "xmark.circle.fill").foregroundColor(.white.opacity(0.5))
                    }
                }
            }
            .padding(.horizontal, 14).padding(.vertical, 12)
            .background(Color.white.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 14))

            Button { Task { await vm.search() } } label: {
                Text("Go").fontWeight(.bold).foregroundColor(.white)
                    .padding(.horizontal, 18).padding(.vertical, 12)
                    .background(Color.orange)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
        }
    }

    // MARK: Switches between the four content states
    @ViewBuilder
    private var contentArea: some View {
        if vm.isLoading {
            Spacer()
            ProgressView().tint(.orange).scaleEffect(1.6)
            Text("Searching the collection...").font(.subheadline).foregroundColor(.white.opacity(0.6)).padding(.top, 12)
            Spacer()
        } else if let err = vm.errorMessage, vm.artworks.isEmpty {
            Spacer()
            Image(systemName: "exclamationmark.triangle.fill").font(.system(size: 44)).foregroundColor(.orange)
            Text(err).multilineTextAlignment(.center).foregroundColor(.white.opacity(0.8)).padding(.horizontal, 40).padding(.top, 8)
            Spacer()
        } else if vm.artworks.isEmpty {
            welcomeState
        } else {
            resultsList
        }
    }

    // MARK: Welcome / empty state with suggestion chips
    private var welcomeState: some View {
        ScrollView {
            VStack(spacing: 24) {
                Image(systemName: "paintpalette.fill")
                    .font(.system(size: 64))
                    .foregroundColor(.orange)
                    .padding(.top, 40)

                Text("Explore the Collection").font(.title2).fontWeight(.bold).foregroundColor(.white)

                Text("Search by artist, style, or keyword\nto discover over 80,000 artworks.")
                    .multilineTextAlignment(.center).font(.subheadline).foregroundColor(.white.opacity(0.6))

                // Suggestion chips
                VStack(alignment: .leading, spacing: 10) {
                    Text("Try searching for:")
                        .font(.caption).fontWeight(.semibold).foregroundColor(.white.opacity(0.5))
                        .textCase(.uppercase).tracking(1)

                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 10) {
                        ForEach(vm.suggestions, id: \.self) { s in
                            Button { Task { await vm.applySuggestion(s) } } label: {
                                Text(s).font(.subheadline).fontWeight(.medium).foregroundColor(.white)
                                    .padding(.horizontal, 12).padding(.vertical, 8).frame(maxWidth: .infinity)
                                    .background(Color.purple.opacity(0.35))
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                    .overlay(RoundedRectangle(cornerRadius: 10)
                                        .strokeBorder(Color.purple.opacity(0.5), lineWidth: 1))
                            }
                        }
                    }
                }.padding(.horizontal)
            }.padding(.bottom, 40)
        }
    }

    // MARK: Search results list
    private var resultsList: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 8) {
                Text("\(vm.artworks.count) artworks found")
                    .font(.caption).fontWeight(.semibold).foregroundColor(.white.opacity(0.5))
                    .textCase(.uppercase).tracking(0.8)
                    .padding(.horizontal).padding(.top, 8)

                ForEach(vm.artworks) { artwork in
                    NavigationLink(destination: ArtworkDetailView(artwork: artwork)) {
                        ArtworkCardView(artwork: artwork).padding(.horizontal)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }.padding(.bottom, 20)
        }
    }
}
