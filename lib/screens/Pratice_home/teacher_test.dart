import 'package:flutter/material.dart';

class LayoutPractice2New extends StatelessWidget {
  const LayoutPractice2New({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //header
              _buildHeader(),
              SizedBox(height: 40),
              //decription
              _buildDecription(),
              Spacer(),
              //login
              _buildLogin(),
              Spacer(),

              //footer
              _buildFooter(),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 150,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            SizedBox(height: 5),
            Container(
              width: 100,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDecription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 350,
          height: 30,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        SizedBox(height: 5),
        Container(
          width: 300,
          height: 30,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        SizedBox(height: 5),
        Container(
          width: 400,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        SizedBox(height: 5),
        Container(
          width: 350,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ],
    );
  }

  Widget _buildLogin() {
    return Column(
      children: [
        Container(
          height: 75,
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            border: Border.all(width: 3, color: Colors.grey),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 35, height: 35, color: Colors.grey),
              SizedBox(width: 8),
              Container(width: 100, height: 20, color: Colors.grey),
            ],
          ),
        ),
        SizedBox(height: 15),
        Container(
          height: 75,
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            border: Border.all(width: 3, color: Colors.grey),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Container(width: 35, height: 35, color: Colors.grey),
              SizedBox(width: 8),
              Container(width: 100, height: 20, color: Colors.grey),
              Spacer(),
              Container(width: 35, height: 35, color: Colors.grey),
            ],
          ),
        ),
        SizedBox(height: 15),
        Row(
          children: [
            Container(width: 30, height: 30, color: Colors.grey),
            SizedBox(width: 10),
            Container(width: 100, height: 20, color: Colors.grey),
            Spacer(),
            Container(width: 100, height: 20, color: Colors.grey),
          ],
        ),
        SizedBox(height: 15),
        Row(
          children: [
            Expanded(flex: 2, child: Container(height: 70, color: Colors.grey)),
            SizedBox(width: 10),
            Expanded(
              child: Container(
                height: 70,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, width: 3),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Row(
      children: [
        Expanded(child: _buildFooterItem()),
        SizedBox(width: 10),
        Expanded(child: _buildFooterItem()),
        SizedBox(width: 10),
        Expanded(child: _buildFooterItem()),
      ],
    );
  }

  Widget _buildFooterItem() {
    return Container(
      height: 200,
      color: Colors.grey,
      child: Center(
        child: Icon(Icons.image_not_supported, color: Colors.amber, size: 100),
      ),
    );
  }
}
