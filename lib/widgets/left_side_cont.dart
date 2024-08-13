import 'package:flutter/material.dart';
import 'package:untitled4/constructor/car_const.dart';

class ContainerLeft extends StatefulWidget {
  const ContainerLeft({super.key});

  @override
  State<ContainerLeft> createState() => _ContainerLeftState();
}

bool _isHovering = false;
int selectedIndex = -1; // -1 means no item is selected

class _ContainerLeftState extends State<ContainerLeft> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height / 4,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18), color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.only(right: 30, left: 50),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                const TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Enter your address',
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.0),
                  ),
                ),
                const Divider(
                  thickness: 1,
                  color: Colors.grey,
                ),
                const SizedBox(height: 10),
                const TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Enter destination',
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.0),
                  ),
                ),
                const Divider(
                  thickness: 1,
                  color: Colors.grey,
                ),
                const SizedBox(
                  height: 10,
                ),
                TextButton(
                    onPressed: () {},
                    child: const Center(
                        child: Text(
                      "Bekat qo'shish",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 25,
                      ),
                    )))
              ],
            ),
          ),
        ),
        const SizedBox(
          height: 3,
        ),
        Container(
          width:
              MediaQuery.of(context).size.width / 3, // Adjust width as needed
          height: MediaQuery.of(context).size.height /
              4.3, // Adjust height as needed
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: GridView.builder(
            itemCount: cars.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // Adjust based on your layout
              childAspectRatio:
                  1.2, // Increase aspect ratio to make containers smaller
              crossAxisSpacing: 6.0, // Reduce spacing between columns
              mainAxisSpacing: 6.0, // Reduce spacing between rows
            ),
            padding: const EdgeInsets.all(10.0), // Reduce padding
            itemBuilder: (context, index) {
              CarConst car = cars[index];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index; // Handle item selection
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: selectedIndex == index ? Colors.grey : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipOval(
                          child: Image.asset(
                            car.image,
                            width: 60, // Adjust width as needed
                            height: 60, // Adjust height as needed
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              car.category, // Display car category
                              style: const TextStyle(
                                fontSize: 10, // Reduced font size
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              '\$${car.price}', // Display car price
                              style: const TextStyle(
                                fontSize: 12, // Reduced font size
                              ),
                            ),
                          ],
                        ),
                       
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(
          height: 3,
        ),
        Container(
          width:
              MediaQuery.of(context).size.width / 2, // Adjust width as needed
          height: MediaQuery.of(context).size.height /
              15, // Adjust height as needed
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Center(
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Haydovchi uchun xat...',
                contentPadding: EdgeInsets.symmetric(horizontal: 16.0),
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 3,
        ),
        InkWell(
          onTap: () {},
          child: Container(
            width:
                MediaQuery.of(context).size.width / 2, // Adjust width as needed
            height: MediaQuery.of(context).size.height /
                15, // Adjust height as needed
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Padding(
              padding: EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Boshqa odam uchun chaqirish",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),
                  Icon(
                    Icons.arrow_right_outlined,
                    color: Colors.black,
                    size: 20,
                  )
                ],
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 3,
        ),
        Container(
          width:
              MediaQuery.of(context).size.width / 2, // Adjust width as needed
          height: MediaQuery.of(context).size.height /
              15, // Adjust height as needed
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceAround, // Space out the elements evenly
            children: [
              const Text(
                "Eshikni o'zim ochaman",
                style: TextStyle(color: Colors.black),
              ),
              TextButton(
                onPressed: () {
                  // Handle Yes action here
                },
                child: const Text(
                  "Yes",
                  style:
                      TextStyle(color: Colors.green), // Adjust color as needed
                ),
              ),
              TextButton(
                onPressed: () {
                  // Handle No action here
                },
                child: const Text(
                  "No",
                  style: TextStyle(color: Colors.red), // Adjust color as needed
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 3,
        ),
        Container(
          width:
              MediaQuery.of(context).size.width / 2, // Adjust width as needed
          height: MediaQuery.of(context).size.height /
              15, // Adjust height as needed
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceAround, // Space out the elements evenly
            children: [
              const Text(
                "Tinch yo'l bo'yi",
                style: TextStyle(color: Colors.black),
              ),
              TextButton(
                onPressed: () {
                  // Handle Yes action here
                },
                child: const Text(
                  "Yes",
                  style:
                      TextStyle(color: Colors.green), // Adjust color as needed
                ),
              ),
              TextButton(
                onPressed: () {
                  // Handle No action here
                },
                child: const Text(
                  "No",
                  style: TextStyle(color: Colors.red), // Adjust color as needed
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 3,
        ),
        Container(
            width:
                MediaQuery.of(context).size.width / 2, // Adjust width as needed
            height: MediaQuery.of(context).size.height /
                11.8, // Adjust height as needed
            decoration: BoxDecoration(
              color: Colors.yellow.shade600,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Center(
                child: Text(
              "Taksi buyurtma qilish",
              style: TextStyle(color: Colors.black, fontSize: 20),
            ))),
      ],
    );
  }
}
