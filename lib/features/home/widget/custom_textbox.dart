import 'package:ecommerce_mobile/features/home/model/textbox_model.dart';
import 'package:flutter/material.dart';

class TextBoxLogin extends StatefulWidget {
  const TextBoxLogin({super.key, required this.item});

  final CustomTextBox item;

  @override
  State<TextBoxLogin> createState() => _TextBoxLoginState();
}

class _TextBoxLoginState extends State<TextBoxLogin> {
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.item.isPassword ? _isObscure : false,
      decoration: InputDecoration(
        hintText: widget.item.hintText,
        contentPadding: EdgeInsets.symmetric(vertical: 20),
        hintStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xff98A0A7),
        ),
        filled: true,
        fillColor: const Color(0xffF5F5F5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Icon(widget.item.icon, color: Color(0xff98A0A7), size: 20),
        ),
        suffixIcon: widget.item.isPassword
            ? IconButton(
                icon: Icon(
                  _isObscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: Color(0xff98A0A7),
                  size: 20,
                ),
                onPressed: () {
                  setState(() {
                    _isObscure = !_isObscure;
                  });
                },
              )
            : null,
      ),
    );
  }
}
