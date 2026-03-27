import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class DimpleList extends StatefulWidget {
  const DimpleList({super.key});

  @override
  State<DimpleList> createState() => _DimpleListState();
}

class _DimpleListState extends State<DimpleList> {
  final TextEditingController _searchProductCode = TextEditingController();
  final TextEditingController _searchMnuOrgCd = TextEditingController();
  final TextEditingController _searchMngCd = TextEditingController();

  List<dynamic> dataList = [];

  @override
  void initState() {
    super.initState();
    fetchData('', '', '');
  }

  Future<void> fetchData(String productCode, String mnuOrgCd, String mngCd) async {
    final Uri url = Uri.parse(
      'http://10.0.2.2:8090/visionai/api/mobile/v1/inspections/dimple',
    ).replace(queryParameters: {
      'limit': '100',
      'offset': '0',
      'productCode' : productCode,
      'mnuOrdCd' : mnuOrgCd,
      'mngCd' : mngCd,
    });
    var response = await http.get(url);

    if (response.statusCode == 200) {
      setState(() {
        print("success : ${response.body}");
        dataList = jsonDecode(response.body)['data'];
      });
    } else {
      print("server error : ${response.statusCode}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue),
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: EdgeInsetsGeometry.all(5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '검사관리',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    'Dimple 검사내역 조회 및 관리',
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ],
              ),
            ),
            SizedBox(
              child: Column(
                  children: [
                    Container(
                      padding: EdgeInsetsGeometry.all(5),
                      margin: EdgeInsetsGeometry.fromLTRB(5, 5, 5, 2),
                      height: 35,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        color: Colors.white,
                      ),
                      child: TextField(
                        controller: _searchProductCode,
                        decoration: InputDecoration(
                          hintText: '품목코드',
                          border: InputBorder.none,
                          hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsetsGeometry.all(5),
                      margin: EdgeInsetsGeometry.fromLTRB(5, 2, 5, 2),
                      height: 35,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        color: Colors.white,
                      ),
                      child: TextField(
                        controller: _searchMnuOrgCd,
                        decoration: InputDecoration(
                          hintText: '제조오더번호',
                          border: InputBorder.none,
                          hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsetsGeometry.all(5),
                      margin: EdgeInsetsGeometry.fromLTRB(5, 2, 5, 2),
                      height: 35,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        color: Colors.white,
                      ),
                      child: TextField(
                        controller: _searchMngCd,
                        decoration: InputDecoration(
                          hintText: '사내관리번호',
                          border: InputBorder.none,
                          hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ),
                    ),
                    Container(
                        margin: EdgeInsetsGeometry.fromLTRB(0, 0, 10, 0),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ElevatedButton(onPressed: (){
                                fetchData(_searchProductCode.text, _searchMnuOrgCd.text, _searchMngCd.text);},
                                  child: Text('조회'))
                            ]
                        )
                    )
                  ]
              ),
            ),
            Padding(padding: EdgeInsetsGeometry.fromLTRB(0, 4, 0, 0)),
            Container(
              color: Colors.blue[200],
              height: 40,
              child: Row(
                children: [
                  Expanded(flex : 3, child: Text('품목코드', textAlign: TextAlign.center,),),
                  Expanded(flex : 3, child: Text('제조오더번호', textAlign: TextAlign.center)),
                  Expanded(flex : 2, child: Text('사내관리번호', textAlign: TextAlign.center)),
                  Expanded(flex : 2, child: Text('이름', textAlign: TextAlign.center)),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: dataList.length,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.grey)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex : 3,
                          child: Text("${dataList[index]['product_code']}",textAlign: TextAlign.center),
                        ),
                        Expanded(
                          flex : 3,
                          child: Text("${dataList[index]['mnu_ord_cd']}", textAlign: TextAlign.center),
                        ),
                        Expanded(flex : 2, child: Text("${dataList[index]['mng_cd']}")),
                        Expanded(
                          flex : 2,
                          child: Text("${dataList[index]['inspector_name']}"),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon : Icon(Icons.home), label: 'home'),
            BottomNavigationBarItem(icon : Icon(Icons.menu), label: 'menu'),
            BottomNavigationBarItem(icon : Icon(Icons.person), label: 'person'),
          ]
      ),
    );
  }

//   @override
//   void dispose() {
//     _searchProductCode.dispose();
//     _searchMnuOrgCd.dispose();
//     _searchMngCd.dispose();
//     super.dispose();
//   }
}

