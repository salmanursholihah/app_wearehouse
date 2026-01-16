import 'package:flutter/material.dart';

class ProductModel {
  String code;
  String name;
  String category;
  String desc;
  bool active;

  ProductModel({
    required this.code,
    required this.name,
    required this.category,
    required this.desc,
    this.active = true,
  });
}

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {

  List<ProductModel> products = [
    ProductModel(
      code: "PRD-001",
      name: "AF-128",
      category: "Sparepart",
      desc: "Air Filter Mesin",
    ),
    ProductModel(
      code: "PRD-002",
      name: "OL-22",
      category: "Consumable",
      desc: "Oli Pelumas",
    ),
  ];

  final List<String> categories = [
    "Sparepart",
    "Elektronik",
    "Consumable",
    "Tools",
  ];

  String keyword = "";
  String filterCat = "All";

  // ================= FORM =================
  void _form({ProductModel? data}) {

    final nameC =
        TextEditingController(text: data?.name);
    final descC =
        TextEditingController(text: data?.desc);

    String selected =
        data?.category ?? categories.first;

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
          bottom:
              MediaQuery.of(context).viewInsets.bottom,
        ),

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Text(
                data == null
                    ? "Tambah Produk"
                    : "Edit Produk",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: nameC,
                decoration: const InputDecoration(
                  labelText: "Nama Produk",
                  prefixIcon:
                      Icon(Icons.shopping_bag),
                ),
              ),

              const SizedBox(height: 10),

              DropdownButtonFormField<String>(
                value: selected,
                decoration: const InputDecoration(
                  labelText: "Kategori",
                  prefixIcon:
                      Icon(Icons.category),
                ),
                items: categories
                    .map((e) =>
                        DropdownMenuItem(
                          value: e,
                          child: Text(e),
                        ))
                    .toList(),
                onChanged: (v) =>
                    selected = v!,
              ),

              const SizedBox(height: 10),

              TextField(
                controller: descC,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: "Deskripsi",
                  prefixIcon:
                      Icon(Icons.notes),
                ),
              ),

              const SizedBox(height: 14),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {

                    if (nameC.text.isEmpty) {
                      _snack(
                          "Nama produk wajib diisi");
                      return;
                    }

                    // CEK DUPLIKAT
                    bool dup = products.any(
                        (e) =>
                            e.name
                                .toLowerCase() ==
                            nameC.text
                                .toLowerCase() &&
                            e != data);

                    if (dup) {
                      _snack(
                          "Nama produk sudah ada");
                      return;
                    }

                    setState(() {
                      if (data == null) {
                        products.add(
                          ProductModel(
                            code:
                                "PRD-${products.length + 1}",
                            name: nameC.text,
                            category: selected,
                            desc: descC.text,
                          ),
                        );
                      } else {
                        data.name = nameC.text;
                        data.category = selected;
                        data.desc = descC.text;
                      }
                    });

                    Navigator.pop(context);
                  },
                  child: const Text("Simpan"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // ================= DETAIL =================
  void _detail(ProductModel p) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(p.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text("Kode: ${p.code}"),
            Text("Kategori: ${p.category}"),
            const SizedBox(height: 8),
            Text(p.desc),
            const SizedBox(height: 8),
            Chip(
              label: Text(p.active
                  ? "Aktif"
                  : "Nonaktif"),
              backgroundColor: p.active
                  ? Colors.green.withOpacity(.2)
                  : Colors.red.withOpacity(.2),
            )
          ],
        ),
      ),
    );
  }

  // ================= DELETE =================
  void _delete(ProductModel p) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus Produk"),
        content: Text(
            "Yakin hapus ${p.name}?"),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style:
                ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.red),
            onPressed: () {
              setState(
                  () => products.remove(p));
              Navigator.pop(context);
            },
            child: const Text("Hapus"),
          )
        ],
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

    var data = products.where((e) {
      final s = e.name
          .toLowerCase()
          .contains(keyword.toLowerCase());

      final f = filterCat == "All" ||
          e.category == filterCat;

      return s && f;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Product"),
        actions: [
          PopupMenuButton(
            onSelected: (v) =>
                setState(() =>
                    filterCat = v),
            itemBuilder: (_) => [
              const PopupMenuItem(
                  value: "All",
                  child: Text("Semua")),
              ...categories.map(
                (e) => PopupMenuItem(
                  value: e,
                  child: Text(e),
                ),
              )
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

          Padding(
            padding:
                const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) =>
                  setState(
                      () => keyword = v),
              decoration: InputDecoration(
                hintText:
                    "Cari produk...",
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
                final p = data[i];

                return Card(
                  margin:
                      const EdgeInsets
                          .all(10),

                  child: ListTile(

                    onTap: () =>
                        _detail(p),

                    leading:
                        CircleAvatar(
                      child:
                          Text(p.name[0]),
                    ),

                    title: Text(
                      p.name,
                      style: const TextStyle(
                          fontWeight:
                              FontWeight
                                  .bold),
                    ),

                    subtitle: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [

                        Text(p.desc),

                        Chip(
                          label: Text(
                              p.category),
                        )
                      ],
                    ),

                    trailing: Row(
                      mainAxisSize:
                          MainAxisSize
                              .min,
                      children: [

                        Switch(
                          value:
                              p.active,
                          onChanged:
                              (v) {
                            setState(() =>
                                p.active =
                                    v);
                          },
                        ),

                        IconButton(
                          icon:
                              const Icon(
                                  Icons
                                      .edit),
                          onPressed: () =>
                              _form(
                                  data:
                                      p),
                        ),

                        IconButton(
                          icon:
                              const Icon(
                                  Icons
                                      .delete,
                                  color:
                                      Colors
                                          .red),
                          onPressed: () =>
                              _delete(
                                  p),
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
