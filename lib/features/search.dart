import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: TextFormField(

          decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: 'Sip & Style',
              hintStyle: TextStyle(fontSize: 16, color: Colors.grey),
              suffixIcon: Icon(Icons.search, color: Colors.grey),
              // Or even closer:
               contentPadding: EdgeInsets.only(right: 0, left: 12, top: 12, bottom: 12),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none
              )
          )
      ),
    );
  }
}
