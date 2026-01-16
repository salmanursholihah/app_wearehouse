import 'package:flutter/material.dart';

class InventoryModel {
  String code;
  String name;
  String category;
  String location;
  int stock;
  int minStock;

  InventoryModel({
    required this.code,
    required this.name,
    required this.category,
    required this.location,
    required this.stock,
    required this.minStock,
  });

  String get status {
    if (stock <= 0) return "Habis";
    if (stock <= minStock) return "Warning";
    return "Aman";
  }

  Color get color {
    switch (status) {
      case "Habis":
        return Colors.red;
      case "Warning":
        return Colors.orange;
      default:
        return Colors.green;
    }
  }
}

class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {

  List<InventoryModel> items = [
    InventoryModel(
      code: "ITM-001",
      name: "Air Filter",
      category: "Sparepart",
      location: "Rack A1",
      stock: 20,
      minStock: 5,
    ),
    InventoryModel(
      code: "ITM-002",
      name: "Oil Filter",
      category: "Sparepart",
      location: "Rack B2",
      stock: 3,
      minStock: 5,
    ),
  ];

  String keyword = "";
  String filterStatus = "All";

  // ================= QUICK STOCK =================
  void _updateStock(InventoryModel item, int value) {
    setState(() {
      item.stock += value;
      if (item.stock < 0) item.stock = 0;
    });

    _snack("Stock ${item.name} diperbarui");
  }

  // ================= FORM =================
  void _form({InventoryModel? data}) {
    final nameC = TextEditingController(text: data?.name);
    final stockC = TextEditingController(
        text: data?.stock.toString());
    final minC = TextEditingController(
        text: data?.minStock.toString());
    final locC = TextEditingController(
        text: data?.location);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),

      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context)
              .viewInsets
              .bottom,
        ),

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Text(
                data == null
                    ? "Tambah Item"
                    : "Edit Item",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: nameC,
                decoration: const InputDecoration(
                  labelText: "Nama Item",
                  prefixIcon:
                      Icon(Icons.inventory),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: stockC,
                keyboardType:
                    TextInputType.number,
                decoration:
                    const InputDecoration(
                  labelText: "Stock",
                  prefixIcon:
                      Icon(Icons.numbers),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: minC,
                keyboardType:
                    TextInputType.number,
                decoration:
                    const InputDecoration(
                  labelText: "Minimum Stock",
                  prefixIcon:
                      Icon(Icons.warning),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: locC,
                decoration:
                    const InputDecoration(
                  labelText: "Lokasi Rak",
                  prefixIcon:
                      Icon(Icons.place),
                ),
              ),

              const SizedBox(height: 14),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (nameC.text.isEmpty) {
                      _snack(
                          "Nama wajib diisi");
                      return;
                    }

                    setState(() {
                      if (data == null) {
                        items.add(
                          InventoryModel(
                            code:
                                "ITM-${items.length + 1}",
                            name: nameC.text,
                            category:
                                "General",
                            location:
                                locC.text,
                            stock: int.parse(
                                stockC.text),
                            minStock:
                                int.parse(
                                    minC.text),
                          ),
                        );
                      } else {
                        data.name =
                            nameC.text;
                        data.stock =
                            int.parse(
                                stockC.text);
                        data.minStock =
                            int.parse(
                                minC.text);
                        data.location =
                            locC.text;
                      }
                    });

                    Navigator.pop(context);
                  },
                  child:
                      const Text("Simpan"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // ================= SUMMARY =================
  Widget _summary() {
    int total = items.length;
    int warning = items
        .where((e) => e.status == "Warning")
        .length;
    int empty = items
        .where((e) => e.status == "Habis")
        .length;

    return Padding(
      padding: const EdgeInsets.all(12),

      child: Row(
        children: [
          _card("Total", "$total",
              Colors.blue),
          _card("Warning", "$warning",
              Colors.orange),
          _card("Habis", "$empty",
              Colors.red),
        ],
      ),
    );
  }

  Widget _card(
      String t, String v, Color c) {
    return Expanded(
      child: Card(
        child: Padding(
          padding:
              const EdgeInsets.all(12),
          child: Column(
            children: [
              Text(t),
              const SizedBox(height: 6),
              Text(
                v,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight:
                      FontWeight.bold,
                  color: c,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _snack(String m) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
            SnackBar(content: Text(m)));
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {

    var data = items.where((e) {
      final s = e.name
          .toLowerCase()
          .contains(keyword
              .toLowerCase());

      final f = filterStatus == "All" ||
          e.status == filterStatus;

      return s && f;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Inventory"),
        actions: [
          PopupMenuButton(
            onSelected: (v) {
              setState(() =>
                  filterStatus = v);
            },
            itemBuilder: (_) => [
              const PopupMenuItem(
                  value: "All",
                  child: Text("Semua")),
              const PopupMenuItem(
                  value: "Aman",
                  child: Text("Aman")),
              const PopupMenuItem(
                  value: "Warning",
                  child: Text("Warning")),
              const PopupMenuItem(
                  value: "Habis",
                  child: Text("Habis")),
            ],
          )
        ],
      ),

      floatingActionButton:
          FloatingActionButton(
        onPressed: () => _form(),
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [

          _summary(),

          Padding(
            padding:
                const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) =>
                  setState(
                      () => keyword = v),
              decoration: InputDecoration(
                hintText:
                    "Cari item...",
                prefixIcon:
                    const Icon(
                        Icons.search),
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius
                          .circular(14),
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: data.length,
              itemBuilder: (_, i) {
                final it = data[i];

                return Card(
                  margin:
                      const EdgeInsets
                          .all(10),

                  child: ListTile(
                    leading:
                        CircleAvatar(
                      backgroundColor:
                          it.color
                              .withOpacity(
                                  0.2),
                      child: Text(
                        it.name[0],
                        style: TextStyle(
                            color: it
                                .color),
                      ),
                    ),

                    title: Text(
                      it.name,
                      style: const TextStyle(
                          fontWeight:
                              FontWeight
                                  .bold),
                    ),

subtitle: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

    Text(
      "Lokasi: ${it.location}",
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),

    const SizedBox(height: 6),

    // 🔥 SOLUSI OVERFLOW
    Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [

        Chip(
          label: Text(it.status),
          backgroundColor: it.color.withOpacity(0.1),
        ),

        Chip(
          label: Text("Stock: ${it.stock}"),
        ),
      ],
    )
  ],
),

                    trailing: Row(
                      mainAxisSize:
                          MainAxisSize
                              .min,
                      children: [

                        IconButton(
                          icon:
                              const Icon(
                                  Icons
                                      .remove),
                          onPressed: () =>
                              _updateStock(
                                  it, -1),
                        ),

                        IconButton(
                          icon:
                              const Icon(
                                  Icons.add),
                          onPressed: () =>
                              _updateStock(
                                  it, 1),
                        ),

                        IconButton(
                          icon:
                              const Icon(
                                  Icons
                                      .edit),
                          onPressed: () =>
                              _form(
                                  data:
                                      it),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
