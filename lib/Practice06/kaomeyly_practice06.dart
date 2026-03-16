import 'package:flutter/material.dart';
import 'package:flutter_application_1/Practice06/chat_model.dart';
import 'package:flutter_application_1/models/chat_dataset.dart';

class KaomeylyPractice06 extends StatefulWidget {
  const KaomeylyPractice06({super.key});

  @override
  State<KaomeylyPractice06> createState() => _KaomeylyPractice06State();
}

class _KaomeylyPractice06State extends State<KaomeylyPractice06> {
  var searchCtrl = TextEditingController();
  var searchData = chatDataset;
  int selectedIndex = 0;
  void searchFunction() {
    setState(() {
      searchData = chatDataset.where(
        (chatDS) {
          return chatDS["userName"]
              .toLowerCase()
              .contains(searchCtrl.text.toLowerCase());
        },
      ).toList();
    });
  }

  void filterUser(String title) {
    setState(() {
      searchData = chatDataset.where(
        (chatDS) {
          return chatDS["category"].toLowerCase() == title.toLowerCase();
        },
      ).toList();
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    searchCtrl.addListener(searchFunction);
    filterUser("primary");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          "Practice",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        leading: Icon(
          Icons.terrain_rounded,
          color: Colors.white,
        ),
        actions: [
          Icon(
            Icons.more_horiz,
            color: Colors.white,
          ),
          SizedBox(width: 10),
          Icon(
            Icons.edit,
            color: Colors.white,
          ),
          SizedBox(width: 10),
        ],
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            children: [
              _buildTextFields(),
              SizedBox(height: 20),
              _buildButtons(),
              SizedBox(height: 20),
              _buildChatList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChatList() {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: searchData.length,
      separatorBuilder: (context, index) {
        return SizedBox(height: 20);
      },
      itemBuilder: (context, index) {
        var chatData = ChatModel.formMap(searchData[index]);
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: Image.network(
                chatData.profileImage,
                width: 50,
                height: 50,
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chatData.userName,
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                  SizedBox(height: 5),
                  Text(
                    chatData.message,
                    style: TextStyle(fontSize: 15, color: Colors.grey),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: 60),
            Text(
              maxLines: 1,
              chatData.timestamp,
              style: TextStyle(
                fontSize: 13,
                color: Colors.white,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _bulidBtnItem(
          title: "Primary",
          index: 0,
        ),
        _bulidBtnItem(title: "General", index: 1),
        _bulidBtnItem(title: "Requests", index: 2),
      ],
    );
  }

  Widget _bulidBtnItem({required title, required int index}) {
    return GestureDetector(
      onTap: () {
        filterUser(title);
        print("select index : $index");
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        width: 120,
        height: 45,
        decoration: BoxDecoration(
          color: selectedIndex == index
              ? Colors.white
              : Colors.white.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: selectedIndex == index
                  ? Colors.black
                  : Colors.white.withValues(alpha: 300),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFields() {
    return TextField(
      controller: searchCtrl,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(255, 62, 51, 51),
        border: OutlineInputBorder(),
        hintText: "Search here ...",
        hintStyle: TextStyle(
          color: Colors.white,
        ),
        prefixIcon: Icon(
          Icons.search,
          color: Colors.white,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.grey,
            width: 3,
          ),
        ),
      ),
    );
  }
}
