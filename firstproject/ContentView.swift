//
//  ContentView.swift
//  firstproject
//
//  Created by Nguyen Xuan Bac on 29/6/26.
//

import SwiftUI

struct Movie: Identifiable {
    let id = UUID()
    let title: String
    let genre: String
    let duration: String
    let rating: String
    let year: String
    let color: Color
    let icon: String
}

struct ContentView: View {
    @State private var searchText = ""
    @State private var selectedCategory = "Tat ca"

    private let categories = ["Tat ca", "Hanh dong", "Tinh cam", "Hai", "Kinh di"]

    private let featuredMovie = Movie(
        title: "Thanh Pho Anh Sang",
        genre: "Hanh dong",
        duration: "2h 12m",
        rating: "9.1",
        year: "2026",
        color: .indigo,
        icon: "play.rectangle.fill"
    )

    private let movies = [
        Movie(title: "Dem Sao Roi", genre: "Tinh cam", duration: "1h 48m", rating: "8.6", year: "2025", color: .pink, icon: "heart.fill"),
        Movie(title: "Nhiem Vu Cuoi", genre: "Hanh dong", duration: "2h 05m", rating: "8.9", year: "2026", color: .orange, icon: "bolt.fill"),
        Movie(title: "Can Ho So 7", genre: "Kinh di", duration: "1h 37m", rating: "8.1", year: "2024", color: .purple, icon: "moon.fill"),
        Movie(title: "Ngay Vui Ve", genre: "Hai", duration: "1h 42m", rating: "8.4", year: "2025", color: .green, icon: "face.smiling.fill")
    ]

    private var filteredMovies: [Movie] {
        movies.filter { movie in
            let matchesCategory = selectedCategory == "Tat ca" || movie.genre == selectedCategory
            let matchesSearch = searchText.isEmpty || movie.title.localizedCaseInsensitiveContains(searchText)
            return matchesCategory && matchesSearch
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.06, green: 0.07, blue: 0.1)
                    .ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 24) {
                        header
                        searchBar
                        featuredSection
                        categoryPicker
                        movieList
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 28)
                }
            }
            .navigationBarHidden(true)
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text("Xin chao")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text("Ban muon xem gi hom nay?")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(.white)
            }

            Spacer()

            Button {
            } label: {
                Image(systemName: "bell.fill")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(Color.white.opacity(0.12), in: Circle())
            }
            .accessibilityLabel("Thong bao")
        }
        .padding(.top, 12)
    }

    private var searchBar: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)

            TextField("Tim phim", text: $searchText)
                .textInputAutocapitalization(.never)
                .foregroundStyle(.white)

            if !searchText.isEmpty {
                Button {
                    searchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
                .accessibilityLabel("Xoa tim kiem")
            }
        }
        .padding(14)
        .background(Color.white.opacity(0.1), in: RoundedRectangle(cornerRadius: 8))
    }

    private var featuredSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Noi bat")
                .font(.headline)
                .foregroundStyle(.white)

            ZStack(alignment: .bottomLeading) {
                LinearGradient(
                    colors: [featuredMovie.color, .cyan.opacity(0.75)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                Image(systemName: featuredMovie.icon)
                    .font(.system(size: 108))
                    .foregroundStyle(.white.opacity(0.14))
                    .offset(x: 165, y: -20)

                VStack(alignment: .leading, spacing: 12) {
                    Label(featuredMovie.rating, systemImage: "star.fill")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.yellow)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.black.opacity(0.24), in: Capsule())

                    VStack(alignment: .leading, spacing: 6) {
                        Text(featuredMovie.title)
                            .font(.title.bold())
                            .foregroundStyle(.white)

                        Text("\(featuredMovie.genre) • \(featuredMovie.duration) • \(featuredMovie.year)")
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(.white.opacity(0.82))
                    }

                    Button {
                    } label: {
                        Label("Xem ngay", systemImage: "play.fill")
                            .font(.headline)
                            .foregroundStyle(.black)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 11)
                            .background(.white, in: RoundedRectangle(cornerRadius: 8))
                    }
                }
                .padding(18)
            }
            .frame(height: 230)
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
    }

    private var categoryPicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(categories, id: \.self) { category in
                    Button {
                        selectedCategory = category
                    } label: {
                        Text(category)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(selectedCategory == category ? .black : .white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(
                                selectedCategory == category ? Color.white : Color.white.opacity(0.1),
                                in: Capsule()
                            )
                    }
                }
            }
        }
    }

    private var movieList: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Danh sach phim")
                    .font(.headline)
                    .foregroundStyle(.white)

                Spacer()

                Text("\(filteredMovies.count) phim")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            if filteredMovies.isEmpty {
                ContentUnavailableView(
                    "Khong tim thay phim",
                    systemImage: "film.stack",
                    description: Text("Thu tu khoa hoac the loai khac.")
                )
                .foregroundStyle(.white)
                .padding(.top, 20)
            } else {
                LazyVStack(spacing: 12) {
                    ForEach(filteredMovies) { movie in
                        MovieRow(movie: movie)
                    }
                }
            }
        }
    }
}

struct MovieRow: View {
    let movie: Movie

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(movie.color.gradient)

                Image(systemName: movie.icon)
                    .font(.title2)
                    .foregroundStyle(.white)
            }
            .frame(width: 72, height: 96)

            VStack(alignment: .leading, spacing: 8) {
                Text(movie.title)
                    .font(.headline)
                    .foregroundStyle(.white)

                Text("\(movie.genre) • \(movie.year)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack(spacing: 12) {
                    Label(movie.rating, systemImage: "star.fill")
                        .foregroundStyle(.yellow)

                    Label(movie.duration, systemImage: "clock")
                        .foregroundStyle(.secondary)
                }
                .font(.caption.weight(.medium))
            }

            Spacer()

            Button {
            } label: {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 32))
                    .foregroundStyle(.white)
            }
            .accessibilityLabel("Phat phim \(movie.title)")
        }
        .padding(12)
        .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 8))
    }
}

#Preview {
    ContentView()
}
