import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'navbar.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  List<Map<String, dynamic>> foods = [
    {"name": "Bakmie", "price": 30000, "image": "assets/Bakmi.png"},
    {"name": "Nasi Goreng", "price": 35000, "image": "assets/nasi Goreng.png"},
    {"name": "Sup Iga", "price": 40000, "image": "assets/Sup Iga.png"},
    {"name": "Nasi Katsu", "price": 25000, "image": "assets/Nasi Katsu.png"}
  ];

  
  String searchQuery = "";

 
  void showAddMenuDialog() {
    TextEditingController nameC = TextEditingController();
    TextEditingController priceC = TextEditingController();
    TextEditingController imageC = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text("Tambah Menu",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                  controller: nameC,
                  decoration:  InputDecoration(labelText: "Nama Makanan", hintStyle: GoogleFonts.poppins(color: Colors.black),)),
              TextField(
                controller: priceC,
                decoration: InputDecoration(labelText: "Harga", hintStyle: GoogleFonts.poppins(color: Colors.black),),
                keyboardType: TextInputType.number,
              ),
              TextField(
                  controller: imageC,
                  decoration:
                      InputDecoration(labelText: "Link Gambar / assets", hintStyle: GoogleFonts.poppins(color: Colors.black),)),
            ],
          ),
          actions: [
            TextButton(
              child:  Text("Batal", style: GoogleFonts.poppins(color: Colors.black),),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: Text("Tambah", style: GoogleFonts.poppins(color: Colors.black),),
              onPressed: () {
                setState(() {
                  foods.add({
                    "name": nameC.text,
                    "price": int.tryParse(priceC.text) ?? 0,
                    "image": imageC.text,
                  });
                });
                Navigator.pop(context);
              },
            )
          ],
        );
      },
    );
  }


  void showEditMenuDialog(int index) {
    TextEditingController nameC =
        TextEditingController(text: foods[index]["name"]);
    TextEditingController priceC =
        TextEditingController(text: foods[index]["price"].toString());
    TextEditingController imageC =
        TextEditingController(text: foods[index]["image"]);

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text("Edit Menu",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                  controller: nameC,
                  decoration: InputDecoration(labelText: "Nama Makanan", hintStyle: GoogleFonts.poppins(color: Colors.black),)),
              TextField(
                controller: priceC,
                decoration: InputDecoration(labelText: "Harga", hintStyle: GoogleFonts.poppins(color: Colors.black),),
                keyboardType: TextInputType.number,
              ),
              TextField(
                  controller: imageC,
                  decoration:
                      InputDecoration(labelText: "Gambar (URL / assets)", hintStyle: GoogleFonts.poppins(color: Colors.black),)),
            ],
          ),
          actions: [
            TextButton(
              child: Text("Cancel", style: GoogleFonts.poppins(color: Colors.black),),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: Text("Simpan", style: GoogleFonts.poppins(color: Colors.black),),
              onPressed: () {
                setState(() {
                  foods[index]["name"] = nameC.text;
                  foods[index]["price"] = int.tryParse(priceC.text) ?? 0;
                  foods[index]["image"] = imageC.text;
                });
                Navigator.pop(context);
              },
            )
          ],
        );
      },
    );
  }

  
  Widget buildFoodItem(int index, List<Map<String, dynamic>> list) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(22)),
                child: list[index]["image"].toString().startsWith("assets/")
                    ? Image.asset(
                        list[index]["image"],
                        width: double.infinity,
                        height: 170,
                        fit: BoxFit.cover,
                      )
                    : Image.network(
                        list[index]["image"],
                        width: double.infinity,
                        height: 170,
                        fit: BoxFit.cover,
                      ),
              ),

              Positioned(
                top: 8,
                right: 8,
                child: PopupMenuButton(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  onSelected: (value) {
                    if (value == "edit") {
                      showEditMenuDialog(
                          foods.indexOf(list[index])); 
                    } else if (value == "delete") {
                      setState(() {
                        foods.remove(list[index]);
                      });
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(value: "edit", child: Text("Edit", style: GoogleFonts.poppins(color: Colors.black),)),
                    PopupMenuItem(value: "delete", child: Text("Delete", style: GoogleFonts.poppins(color: Colors.black),)),
                  ],
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(50)),
                    child:
                        const Icon(Icons.more_vert, color: Colors.white, size: 18),
                  ),
                ),
              ),
            ],
          ),

    
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(list[index]["name"],
                    style: GoogleFonts.poppins(
                        fontSize: 14, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text("Rp ${list[index]["price"]}",
                    style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: const Color.fromARGB(255, 165, 125, 5))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
  
    List<Map<String, dynamic>> filteredFoods = foods
        .where((item) => item["name"]
            .toString()
            .toLowerCase()
            .contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: showAddMenuDialog,
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 255, 236, 189),
              Colors.white,
            ],
          ),
        ),

        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 60, left: 24, right: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text("Menu",
                    style: GoogleFonts.poppins(
                        fontSize: 30, fontWeight: FontWeight.w700)),
              ),

              const SizedBox(height: 20),

              Text("Delisto",
                  style: GoogleFonts.poppins(
                      color: Colors.black54,
                      fontSize: 15,
                      fontWeight: FontWeight.w700)),
              Text("Special For You",
                  style: GoogleFonts.poppins(
                      color: const Color.fromARGB(198, 133, 100, 0),
                      fontSize: 30,
                      fontWeight: FontWeight.w800)),

              const SizedBox(height: 20),

          
              Container(
                height: 50,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  onChanged: (value) => setState(() => searchQuery = value),
                  decoration: InputDecoration(
                      hintText: "Search on Delisto", hintStyle: GoogleFonts.poppins(color: Colors.grey),
                      prefixIcon: Icon(Icons.search),
                      border: InputBorder.none),
                ),
              ),

              const SizedBox(height: 25),

            
              GridView.builder(
                itemCount: filteredFoods.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.9,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                ),
                itemBuilder: (context, index) {
                  return buildFoodItem(index, filteredFoods);
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      bottomNavigationBar: MyNavBar(1),
    );
  }
}
