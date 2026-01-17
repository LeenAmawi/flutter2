import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phone1Controller = TextEditingController();
  final TextEditingController phone2Controller = TextEditingController();

  String city = 'Jenin';

  final List<String> cities = [
    'Ramallah', 'Nablus', 'Hebron', 'Bethlehem', 'Gaza', 'Jenin',
    'Tulkarm', 'Qalqilya', 'Salfit', 'Jericho', 'Tubas', 'Jerusalem',

  ];

  Widget buildField(String label, TextEditingController controller, {bool isOptional = false}) {
    return Padding(
      padding: EdgeInsets.only(left: 30, right: 30, top: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 20, bottom: 6),
            child: Text(
              label,
              style: GoogleFonts.alegreya(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.lime[900],
              ),
            ),
          ),
          SizedBox(
            width: 300,
            height: 50,
            child: TextFormField(
              controller: controller,
              style: GoogleFonts.alegreya(
                fontSize: 13,
                color:  Color.fromRGBO(0, 0, 0, 1),
                fontWeight: FontWeight.bold,
              ),
              validator: (value) {
                if (!isOptional && (value == null || value.isEmpty)) {
                  return 'Please enter $label';
                }
                return null;
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: Color.fromARGB(255, 252, 253, 251),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.lime[900]!, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.lime[900]!, width: 2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(

      insetPadding: EdgeInsets.all(19),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ////////////// Header //////////////////
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 7),
                    decoration: BoxDecoration(
                      color: Colors.lime[900],
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Complete Your Order',
                        style: GoogleFonts.alegreya(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Form(key: _formKey,
                    child: Column(
                      children: [
                        buildField('Full Name', fullNameController),
                        Padding(
                          padding:  EdgeInsets.only(left: 30, right: 30, top: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 20, bottom: 6),
                                child: Text(
                                  'City',
                                  style: GoogleFonts.alegreya(fontSize: 14, color: Colors.lime[900], fontWeight: FontWeight.bold),
                                ),
                              ),
                              SizedBox(
                                width: 300,
                                child: DropdownButtonFormField<String>(
                                  value: city,
                                  items: cities.map((c) {
                                    return DropdownMenuItem(value: c, child: Text(c,style: GoogleFonts.alegreya(fontSize: 14, color: const Color.fromARGB(255, 0, 0, 0), fontWeight: FontWeight.bold),));
                                  }).toList(),
                                  onChanged: (val) => setState(() => city = val!),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Color.fromARGB(255, 252, 253, 251),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                      borderSide: BorderSide(color: Colors.lime[900]!, width: 1),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                      borderSide: BorderSide(color: Colors.lime[900]!, width: 2),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        buildField('Address', addressController),
                        buildField('Phone Number', phone1Controller),
                        buildField('Phone Number 2 (Optional)', phone2Controller, isOptional: true),
                        SizedBox(height: 20),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                          child: Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color.fromARGB(255, 160, 33, 33),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),

                                    ),
                                  ),
                                  child: Text(
                                    'Cancel',
                                    style: GoogleFonts.alegreya(color: Colors.white, fontSize: 14),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('Order Confirmed!')),
                                      );Navigator.pop(context);
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(

                                    backgroundColor: Colors.green[700],
                                    shape: RoundedRectangleBorder(

                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Text(
                                    'Confirm',
                                    style: GoogleFonts.alegreya(color: Colors.white, fontSize: 14),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          /////////////// Close Button///////////////////
          Positioned(
            top: -10,
            right: -8,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: CircleAvatar(
                radius: 10,
                backgroundColor: Color.fromARGB(255, 121, 28, 28),
                child: Icon(Icons.close, size: 14, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}