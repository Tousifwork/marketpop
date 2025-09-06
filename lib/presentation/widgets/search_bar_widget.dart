import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final VoidCallback onFilterPressed;

  const SearchBarWidget({
    super.key,
    required this.onFilterPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3C7),
              borderRadius: BorderRadius.circular(200),
              border: Border.all(
                width: 1, // Border width
                color: const Color(0xFF1B1B1B), // Border color
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: Color(0xFF1B1B1B)),
                const SizedBox(width: 5),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search',
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.location_on_outlined, color: Color(0xFF1B1B1B)),
                  onPressed: () {
                    // TODO: Add location icon pressed logic
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.calendar_month_outlined, color: Color(0xFF1B1B1B)),
                  onPressed: () {
                    // TODO: Add calendar icon pressed logic
                  },
                ),
              ],
            ),
          ),
        ),
        IconButton(
          onPressed: onFilterPressed,
          icon: const Icon(Icons.filter_list),
        ),
      ],
    );
  }
}
