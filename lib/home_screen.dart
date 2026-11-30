import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const url = "https://get-facts.wandi.dev/facts.json";
  List<dynamic> fafcts = [];
  bool isLoading = true;

  void getFacts() async {
    try {
      Response response = await Dio().get(url);
      fafcts = response.data;
      isLoading = false;
      setState(() {});
    } catch (e) {
      AlertDialog(title: Text("Error"), content: Text("Gagal mengambil data!"));
      isLoading = false;
    }
  }

  @override
  void initState() {
    getFacts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("FunFact")),
      body: Center(
        child: isLoading
            ? CircularProgressIndicator()
            : PageView.builder(
                itemCount: fafcts.length,
                itemBuilder: (context, index) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsetsGeometry.all(50),
                      child: Text(
                        fafcts[index],
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 15),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
