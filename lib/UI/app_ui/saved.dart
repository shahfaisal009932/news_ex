import 'package:flutter/material.dart';

class Saved extends StatefulWidget {
  Saved({super.key});

  @override
  State<Saved> createState() => _SavedState();

  /// buildTab
  static Widget buildTab(String text, bool isActive) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Column(
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? Colors.black : Colors.grey,
            ),
          ),
          if (isActive)
            Container(
              margin: const EdgeInsets.only(top: 4),
              height: 2,
              width: 20,
              color: Colors.orange,
            ),
        ],
      ),
    );
  }

  // Category Chip
  static Widget buildCategoryChip(String text, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.orange : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(color: isSelected ? Colors.white : Colors.black),
      ),
    );
  }
}

class _SavedState extends State<Saved> {
  @override
  Widget build(BuildContext context) {
    bool showSearchBar = false;
    TextEditingController _searchController = TextEditingController();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Your Bookmark",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  showSearchBar
                      ? Container(
                          height: 50,
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: Colors.grey.shade400),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.search, color: Colors.black),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: _searchController,
                                  decoration: const InputDecoration(
                                    hintText: "Search...",
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.close,
                                  color: Colors.black,
                                ),
                                onPressed: () {
                                  setState(() {
                                    showSearchBar = false; // back to icon
                                    _searchController.clear();
                                  });
                                },
                              ),
                            ],
                          ),
                        )
                      : GestureDetector(
                          onTap: () {
                            setState(() {
                              showSearchBar = true; // search bar dikhega
                            });
                          },
                          child: Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey.shade400,
                                width: 1,
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.search,
                                size: 28,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                  //Icon(Icons.search, size: 28),
                ],
              ),
              const SizedBox(height: 16),

              // Tabs
              Row(
                children: [
                  Saved.buildTab("All Collection", true),
                  Saved.buildTab("Shared", false),
                  Saved.buildTab("Private", false),
                ],
              ),
              const SizedBox(height: 20),

              // No Bookmark Section
              Expanded(
                child: Column(
                  children: [
                    const Spacer(),
                    Center(
                      child: Column(
                        children: [
                          Image.network(
                            "https://cdn-icons-png.flaticon.com/512/7486/7486744.png",
                            height: 120,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            "No Bookmarks Yet",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "It looks like you haven't bookmarked any articles yet.\nStart exploring and save the articles you love for easy access later.",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              minimumSize: const Size(double.infinity, 50),
                            ),
                            onPressed: () {},
                            child: const Text("Explore Latest News"),
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              minimumSize: const Size(double.infinity, 50),
                            ),
                            onPressed: () {},
                            child: const Text("Create New Collection"),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),

              // Latest News Section
              const SizedBox(height: 10),
              const Text(
                "Latest News",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              // Categories
              SizedBox(
                height: 35,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Saved.buildCategoryChip("All", true),
                    Saved.buildCategoryChip("Fashion", false),
                    Saved.buildCategoryChip("Politics", false),
                    Saved.buildCategoryChip("Sports", false),
                    Saved.buildCategoryChip("Technology", false),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Example News
              Row(
                children: const [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                      "https://randomuser.me/api/portraits/men/32.jpg",
                    ),
                  ),
                  SizedBox(width: 10),
                  Text("Craig Bator  •  Technology"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
