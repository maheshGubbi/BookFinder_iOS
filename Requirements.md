🚀 Core Features
Screen 1: Book Search
✅ Search functionality with book title input
✅ REST API integration with Open Library API
✅ Results list displaying title, author, and thumbnail
✅ Pull-to-refresh with shimmer loading animation
✅ Pagination for infinite scrolling
Screen 2: Book Details
✅ Detailed book information display
✅ Animated book cover (rotation animation)
✅ Save book locally using SQLite database
✅ Favorite/unfavorite functionality
🔧 Technical Stack
iOS Requirements
● Language: Swift
● UI: SwiftUI
● Architecture: MVVM with Clean Architecture
● Networking: URLSession with Combine
● Database: Core Data or SQLite
● Images: AsyncImage or Kingfisher
● State Management: ObservableObject/@Published
● Dependency Injection: Manual or Resolver
📡 API Integration
Open Library API Endpoints
Search: https://openlibrary.org/search.json?title={query}&limit=20&page={page}
Book Cover: https://covers.openlibrary.org/b/id/{cover_id}-M.jpg
Book Details: https://openlibrary.org/works/{work_id}.json
API Response Example
{
"docs": [
{
"title": "The Great Gatsby",
"author_name": ["F. Scott Fitzgerald"],
"cover_i": 8739161,
"key": "/works/OL468516W",
"first_publish_year": 1925,
"isbn": ["9780743273565"]
}
],
"numFound": 1000
}

🏗 Architecture Requirements
Clean Architecture Structure
📱 Implementation Requirements
Search Screen
● Search bar with real-time input validation
● Grid/list view of book results
● Shimmer loading animation during API calls
● Pull-to-refresh functionality
● Infinite scrolling with pagination
● Empty state and error handling
Details Screen
● Book cover with rotation animation
● Book information (title, author, year, description)
● Save/unsave button with local storage
● Navigation back to search
● Loading states and error handling
Database Schema
-- Books table
CREATE TABLE books (
id TEXT PRIMARY KEY,
title TEXT NOT NULL,
author TEXT,
cover_url TEXT,
publish_year INTEGER,
description TEXT,
is_saved BOOLEAN DEFAULT FALSE,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
Deliverables
Code Submission
● Complete native app for chosen platform
● Clean architecture implementation
● REST API integration with pagination
● SQLite local storage for saved books
● Pull-to-refresh and animations
● Error handling and loading states
Documentation (README.md)
● Setup Instructions: Step-by-step setup guide
● Architecture Explanation: MVVM + Clean Architecture approach
● API Integration: How you handled networking and pagination
● Cross-Platform Discussion: How you'd adapt to other platform
● Database Design: Local storage implementation
● Known Limitations: Any assumptions or constraints
Testing
● Unit tests for at least one use case (repository or ViewModel)
● API integration tests
● Database operation tests


Mainly 2 apis

api's used:
https://openlibrary.org/search.json?title={query}&limit=20&page={page}

response: {
  "numFound": 2021,
  "start": 0,
  "numFoundExact": true,
  "num_found": 2021,
  "documentation_url": "https://openlibrary.org/dev/docs/api/search",
  "q": "",
  "offset": null,
  "docs": [
    {
      "author_key": [
        "OL15006165A"
      ],
      "author_name": [
        "Chandeep Chhabra"
      ],
      "cover_edition_key": "OL57581412M",
      "cover_i": 15089478,
      "ebook_access": "no_ebook",
      "edition_count": 1,
      "first_publish_year": 2025,
      "has_fulltext": false,
      "key": "/works/OL42436048W",
      "language": [
        "eng"
      ],
      "public_scan_b": false,
      "title": "Power Query Beyond the User Interface"
    },
    {
      "author_key": [
        "OL402524A",
        "OL20531A"
      ],
      "author_name": [
        "Neil deGrasse Tyson",
        "Jame Trefil"
      ],
      "cover_edition_key": "OL32520936M",
      "cover_i": 11172335,
      "ebook_access": "no_ebook",
      "edition_count": 4,
      "first_publish_year": 2021,
      "has_fulltext": false,
      "key": "/works/OL24535565W",
      "language": [
        "eng"
      ],
      "public_scan_b": false,
      "title": "Cosmic Queries"
    },
    {
      "author_key": [
        "OL9197904A"
      ],
      "author_name": [
        "Oxford Journals (Firm)"
      ],
      "cover_edition_key": "OL32359092M",
      "cover_i": 10998785,
      "ebook_access": "no_ebook",
      "edition_count": 14,
      "first_publish_year": 2015,
      "has_fulltext": false,
      "key": "/works/OL24430722W",
      "public_scan_b": false,
      "title": "Notes And Queries"
    },
    {
      "author_key": [
        "OL6010602A"
      ],
      "author_name": [
        "Martim de Albuquerque"
      ],
      "cover_edition_key": "OL20478482M",
      "cover_i": 6042435,
      "ebook_access": "public",
      "edition_count": 13,
      "first_publish_year": 1851,
      "has_fulltext": true,
      "ia": [
        "notesandqueries26albugoog",
        "notesandqueries35albugoog",
        "notesandqueries15albugoog",
        "notesandqueries21albugoog",
        "notesandqueries30albugoog",
        "notesandqueries29albugoog",
        "notesandqueries33albugoog",
        "notesandqueries04albugoog",
        "notesandqueries36albugoog",
        "notesandqueries19albugoog",
        "notesandqueries06albugoog",
        "notesandqueries40albugoog",
        "notesandqueries13albugoog"
      ],
      "ia_collection_s": "americana",
      "key": "/works/OL13119179W",
      "lending_edition_s": "OL20457641M",
      "lending_identifier_s": "notesandqueries26albugoog",
      "public_scan_b": true,
      "title": "Notes and Queries"
    },
    {
      "author_key": [
        "OL7561292A",
        "OL7923451A"
      ],
      "author_name": [
        "Troels Andreasen",
        "Henrik Legind Larsen"
      ],
      "cover_edition_key": "OL682398M",
      "cover_i": 3786406,
      "ebook_access": "printdisabled",
      "edition_count": 11,
      "first_publish_year": 1997,
      "has_fulltext": true,
      "ia": [
        "flexiblequeryans0000unse"
      ],
      "ia_collection_s": "internetarchivebooks;johnshopkins-ol;printdisabled;riceuniversity-ol;rochester-ol;universityofarizona-ol;universityofcoloradoboulder-ol",
      "key": "/works/OL19222602W",
      "language": [
        "eng"
      ],
      "public_scan_b": false,
      "title": "Flexible query answering systems"
    },
    {
      "author_key": [
        "OL1035737A"
      ],
      "author_name": [
        "Benjamin F. DeCosta"
      ],
      "cover_edition_key": "OL20455410M",
      "cover_i": 6008788,
      "ebook_access": "public",
      "edition_count": 11,
      "first_publish_year": 1879,
      "has_fulltext": true,
      "ia": [
        "magazineamerica07stevgoog",
        "magazineamerica18stevgoog",
        "magazineamerica09stevgoog",
        "magazineamerica16stevgoog",
        "magazineamerica20stevgoog",
        "magazineamerica13stevgoog",
        "magazineamerica00decogoog",
        "magazineamerica04stevgoog",
        "magazineamerica05stevgoog",
        "magazineamerica02stevgoog",
        "magazineamerica10stevgoog"
      ],
      "ia_collection_s": "americana",
      "key": "/works/OL16843703W",
      "lending_edition_s": "OL20611726M",
      "lending_identifier_s": "magazineamerica07stevgoog",
      "public_scan_b": true,
      "title": "The Magazine of American history with notes and queries"
    },
    {
      "author_key": [
        "OL8924480A"
      ],
      "author_name": [
        "Luís Damas"
      ],
      "cover_edition_key": "OL35269083M",
      "cover_i": 12082956,
      "ebook_access": "no_ebook",
      "edition_count": 1,
      "first_publish_year": 2017,
      "has_fulltext": false,
      "key": "/works/OL26130846W",
      "public_scan_b": false,
      "title": "SQL - Structured Query Language"
    },
    {
      "author_key": [
        "OL1431116A"
      ],
      "author_name": [
        "Michael Alexander"
      ],
      "cover_edition_key": "OL27205958M",
      "cover_i": 14368569,
      "ebook_access": "printdisabled",
      "edition_count": 1,
      "first_publish_year": 2016,
      "has_fulltext": true,
      "ia": [
        "excelpowerpivotp0000alex"
      ],
      "ia_collection_s": "internetarchivebooks;printdisabled",
      "key": "/works/OL20025909W",
      "language": [
        "eng"
      ],
      "public_scan_b": false,
      "title": "Excel Power Pivot & Power Query for dummies"
    },
    {
      "cover_edition_key": "OL24619087M",
      "cover_i": 6796107,
      "ebook_access": "borrowable",
      "edition_count": 1,
      "first_publish_year": 1993,
      "has_fulltext": true,
      "ia": [
        "microsoftqueryve00micr"
      ],
      "ia_collection_s": "inlibrary;internetarchivebooks;printdisabled",
      "key": "/works/OL15691010W",
      "language": [
        "eng"
      ],
      "lending_edition_s": "OL24619087M",
      "lending_identifier_s": "microsoftqueryve00micr",
      "public_scan_b": false,
      "title": "Microsoft Query, version 1.0"
    },
    {
      "author_key": [
        "OL1977357A"
      ],
      "author_name": [
        "Royal Anthropological Institute of Great Britain and Ireland."
      ],
      "cover_edition_key": "OL6108117M",
      "cover_i": 5815886,
      "ebook_access": "public",
      "edition_count": 5,
      "first_publish_year": 1951,
      "has_fulltext": true,
      "ia": [
        "notesandqueries00readgoog"
      ],
      "ia_collection_s": "americana",
      "key": "/works/OL7048042W",
      "language": [
        "eng"
      ],
      "lending_edition_s": "OL6108117M",
      "lending_identifier_s": "notesandqueries00readgoog",
      "public_scan_b": true,
      "title": "Notes and queries on anthropology"
    },
    {
      "author_key": [
        "OL7286590A"
      ],
      "author_name": [
        "Christopher Webb"
      ],
      "cover_edition_key": "OL26838132M",
      "cover_i": 8513826,
      "ebook_access": "no_ebook",
      "edition_count": 2,
      "first_publish_year": 2014,
      "has_fulltext": false,
      "key": "/works/OL19547554W",
      "language": [
        "eng"
      ],
      "public_scan_b": false,
      "title": "Power Query for Power BI and Excel"
    },
    {
      "author_key": [
        "OL7962148A"
      ],
      "author_name": [
        "Gil Raviv"
      ],
      "cover_edition_key": "OL28213138M",
      "cover_i": 10147177,
      "ebook_access": "no_ebook",
      "edition_count": 4,
      "first_publish_year": 2018,
      "has_fulltext": false,
      "key": "/works/OL20839257W",
      "language": [
        "eng"
      ],
      "public_scan_b": false,
      "title": "Collect, Combine, and Transform Data Using Power Query in Excel and Power BI"
    },
    {
      "cover_edition_key": "OL20470097M",
      "cover_i": 6025007,
      "ebook_access": "public",
      "edition_count": 9,
      "first_publish_year": 1858,
      "has_fulltext": true,
      "ia": [
        "historicalmagaz06stilgoog",
        "historicalmagaz08stilgoog",
        "historicalmagaz05stilgoog",
        "historicalmagaz02stilgoog",
        "historicalmagaz01stilgoog",
        "historicalmagaz04stilgoog",
        "historicalmagaz00stilgoog",
        "historicalmagaz03stilgoog",
        "historicalmagaz09stilgoog"
      ],
      "ia_collection_s": "americana",
      "key": "/works/OL16876200W",
      "language": [
        "eng"
      ],
      "lending_edition_s": "OL20578011M",
      "lending_identifier_s": "historicalmagaz06stilgoog",
      "public_scan_b": true,
      "title": "The Historical magazine and notes and queries concerning the antiquities, history and biography of America"
    },
    {
      "author_key": [
        "OL9865291A"
      ],
      "author_name": [
        "Andrea Janicijevic"
      ],
      "cover_edition_key": "OL35277096M",
      "cover_i": 12090209,
      "ebook_access": "no_ebook",
      "edition_count": 2,
      "first_publish_year": 2021,
      "has_fulltext": false,
      "key": "/works/OL26136445W",
      "language": [
        "eng"
      ],
      "public_scan_b": false,
      "title": "Power Query Cookbook"
    },
    {
      "author_key": [
        "OL317300A"
      ],
      "author_name": [
        "William Abbatt"
      ],
      "cover_edition_key": "OL23548140M",
      "cover_i": 6240624,
      "ebook_access": "public",
      "edition_count": 7,
      "first_publish_year": 1905,
      "has_fulltext": true,
      "ia": [
        "magazinehistory06abbagoog",
        "magazinehistory07abbagoog",
        "magazinehistory14abbagoog",
        "magazinehistory08abbagoog",
        "magazinehistory18abbagoog",
        "magazinehistory12abbagoog",
        "magazinehistory11abbagoog"
      ],
      "ia_collection_s": "americana",
      "key": "/works/OL2344026W",
      "language": [
        "eng"
      ],
      "lending_edition_s": "OL23548140M",
      "lending_identifier_s": "magazinehistory06abbagoog",
      "public_scan_b": true,
      "title": "The Magazine of history with notes and queries"
    },
    {
      "author_key": [
        "OL8302909A",
        "OL8473572A"
      ],
      "author_name": [
        "Linda Foulkes",
        "Warren Sparrow"
      ],
      "ebook_access": "no_ebook",
      "edition_count": 1,
      "first_publish_year": 2020,
      "has_fulltext": false,
      "key": "/works/OL22153896W",
      "language": [
        "eng"
      ],
      "public_scan_b": false,
      "title": "Learn Power Query"
    },
    {
      "author_key": [
        "OL1926490A"
      ],
      "author_name": [
        "David Lipscomb"
      ],
      "cover_edition_key": "OL6633298M",
      "cover_i": 9523388,
      "ebook_access": "public",
      "edition_count": 5,
      "first_publish_year": 1910,
      "has_fulltext": true,
      "ia": [
        "queriesanswers00lips",
        "queriesanswers00lip"
      ],
      "ia_collection_s": "americana;library_of_congress",
      "key": "/works/OL6944384W",
      "language": [
        "eng"
      ],
      "lending_edition_s": "OL7018680M",
      "lending_identifier_s": "queriesanswers00lips",
      "public_scan_b": true,
      "title": "Queries and answers"
    },
    {
      "author_key": [
        "OL589072A"
      ],
      "author_name": [
        "Dan Ehrmann"
      ],
      "cover_edition_key": "OL1162233M",
      "cover_i": 8675189,
      "ebook_access": "borrowable",
      "edition_count": 4,
      "first_publish_year": 1993,
      "has_fulltext": true,
      "ia": [
        "paradoxqueriesde0000ehrm"
      ],
      "ia_collection_s": "inlibrary;internetarchivebooks;printdisabled",
      "key": "/works/OL3518531W",
      "language": [
        "eng"
      ],
      "lending_edition_s": "OL1162233M",
      "lending_identifier_s": "paradoxqueriesde0000ehrm",
      "public_scan_b": false,
      "title": "Paradox queries"
    },
    {
      "author_key": [
        "OL7892959A",
        "OL2425723A",
        "OL9986935A",
        "OL9986936A",
        "OL7459666A"
      ],
      "author_name": [
        "Angela Bonifati",
        "George Fletcher",
        "Hannes Voigt",
        "Nikolay Yakovets",
        "H. V. Jagadish"
      ],
      "ebook_access": "no_ebook",
      "edition_count": 4,
      "first_publish_year": 2018,
      "has_fulltext": false,
      "key": "/works/OL26503452W",
      "language": [
        "eng"
      ],
      "public_scan_b": false,
      "title": "Querying Graphs"
    },
    {
      "author_key": [
        "OL9524185A",
        "OL9524186A",
        "OL7459666A"
      ],
      "author_name": [
        "Foto Afrati",
        "Rada Chirkova",
        "H. V. Jagadish"
      ],
      "ebook_access": "no_ebook",
      "edition_count": 5,
      "first_publish_year": 2017,
      "has_fulltext": false,
      "key": "/works/OL25220721W",
      "language": [
        "eng"
      ],
      "public_scan_b": false,
      "title": "Answering Queries Using Views"
    }
  ]
}

https://openlibrary.org/works/OL42436048W.json
response: {"type": {"key": "/type/work"}, "title": "Power Query Beyond the User Interface", "authors": [{"type": {"key": "/type/author_role"}, "author": {"key": "/authors/OL15006165A"}}], "key": "/works/OL42436048W", "latest_revision": 1, "revision": 1, "created": {"type": "/type/datetime", "value": "2025-01-25T01:59:39.886620"}, "last_modified": {"type": "/type/datetime", "value": "2025-01-25T01:59:39.886620"}}