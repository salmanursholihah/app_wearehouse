import 'package:flutter/material.dart';

class CategoryModel {
  String code;
  String name;
  String desc;
  bool active;
  int totalItem;
  Color color;

  CategoryModel({
    required this.code,
    required this.name,
    required this.desc,
    required this.active,
    required this.totalItem,
    required this.color,
  });
}

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {

  List<CategoryModel> categories = [
    CategoryModel(
      code: "CAT-01",
      name: "Sparepart",
      desc: "Komponen pengganti mesin",
      active: true,
      totalItem: 24,
      color: Colors.blue,
    ),
    CategoryModel(
      code: "CAT-02",
      name: "Elektronik",
      desc: "Perangkat elektronik",
      active: true,
      totalItem: 12,
      color: Colors.green,
    ),
    CategoryModel(
      code: "CAT-03",
      name: "Consumable",
      desc: "Barang habis pakai",
      active: false,
      totalItem: 5,
      color: Colors.orange,
    ),
  ];

  String keyword = "";
  bool showActiveOnly = false;

  // ================= FORM BOTTOM SHEET =================
  void _form({CategoryModel? data}) {
    final codeC = TextEditingController(text: data?.code);
    final nameC = TextEditingController(text: data?.name);
    final descC = TextEditingController(text: data?.desc);
    bool active = data?.active ?? true;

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
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),

        child: StatefulBuilder(
          builder: (context, setModal) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  Text(
                    data == null
                        ? "Tambah Kategori"
                        : "Edit Kategori",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextField(
                    controller: codeC,
                    decoration: const InputDecoration(
                      labelText: "Kode",
                      prefixIcon: Icon(Icons.qr_code),
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextField(
                    controller: nameC,
                    decoration: const InputDecoration(
                      labelText: "Nama",
                      prefixIcon: Icon(Icons.category),
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextField(
                    controller: descC,
                    decoration: const InputDecoration(
                      labelText: "Deskripsi",
                      prefixIcon: Icon(Icons.notes),
                    ),
                  ),

                  SwitchListTile(
                    value: active,
                    title: const Text("Status Aktif"),
                    onChanged: (v) {
                      setModal(() => active = v);
                    },
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (nameC.text.isEmpty) {
                          _snack("Nama wajib diisi");
                          return;
                        }

                        setState(() {
                          if (data == null) {
                            categories.add(
                              CategoryModel(
                                code: codeC.text,
                                name: nameC.text,
                                desc: descC.text,
                                active: active,
                                totalItem: 0,
                                color: Colors.primaries[
                                    categories.length %
                                        Colors.primaries
                                            .length],
                              ),
                            );
                          } else {
                            data.code = codeC.text;
                            data.name = nameC.text;
                            data.desc = descC.text;
                            data.active = active;
                          }
                        });

                        Navigator.pop(context);
                      },
                      child: const Text("Simpan"),
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // ================= DELETE =================
  void _delete(CategoryModel data) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus"),
        content: Text(
            "Hapus kategori ${data.name}?"),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              setState(() =>
                  categories.remove(data));
              Navigator.pop(context);
              _snack("Terhapus");
            },
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {

    var data = categories.where((e) {
      final search = e.name
          .toLowerCase()
          .contains(keyword.toLowerCase());

      final status =
          !showActiveOnly || e.active;

      return search && status;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Category"),
        actions: [
          IconButton(
            icon: Icon(
              showActiveOnly
                  ? Icons.check_circle
                  : Icons.filter_alt,
            ),
            onPressed: () {
              setState(() =>
                  showActiveOnly =
                      !showActiveOnly);
            },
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

          // SEARCH
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) =>
                  setState(() => keyword = v),

              decoration: InputDecoration(
                hintText: "Cari kategori...",
                prefixIcon:
                    const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(14),
                ),
              ),
            ),
          ),

          Expanded(
            child: data.isEmpty
                ? const Center(
                    child: Text(
                        "Belum ada data"),
                  )
                : ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (_, i) {
                      final c = data[i];

                      return Card(
                        margin:
                            const EdgeInsets
                                .all(10),

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(16),
                        ),

                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor:
                                c.color
                                    .withOpacity(
                                        0.2),
                            child: Text(
                              c.name[0],
                              style: TextStyle(
                                color: c.color,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),
                          ),

                          title: Text(
                            c.name,
                            style:
                                const TextStyle(
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),

                        subtitle: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

    Text(
      c.desc,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),

    const SizedBox(height: 6),

    Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [

        Chip(label: Text(c.code)),

        Chip(
          backgroundColor: c.active
              ? Colors.green.shade50
              : Colors.red.shade50,
          label: Text(
            c.active ? "Aktif" : "Nonaktif",
          ),
        ),

        Chip(label: Text("${c.totalItem} item")),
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
                                icon: const Icon(
                                    Icons.edit),
                                onPressed: () =>
                                    _form(
                                        data:
                                            c),
                              ),
                              IconButton(
                                icon:
                                    const Icon(
                                  Icons.delete,
                                  color:
                                      Colors.red,
                                ),
                                onPressed: () =>
                                    _delete(c),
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
