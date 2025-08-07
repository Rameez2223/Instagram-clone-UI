import 'package:flutter/material.dart';

class UiHelper {
  static imageWidget({required String imageUrl}) {
    return Image.asset('assets/images/$imageUrl');
  }

  static customText(
      {required TextEditingController controller,
      required String text,
      required bool hind,
      required TextInputType textInputType,
      Icon? icon}) {
    return Container(
      height: 44,
      width: 343,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 63, 63, 63),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: const Color.fromARGB(115, 188, 185, 185)),
      ),
      child: TextField(
        controller: controller,
        obscureText: hind,
        keyboardType: textInputType,
        decoration: InputDecoration(
            hintText: text,
            hintStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Color(0xffffffff)),
            border: InputBorder.none,
            prefix: icon != null
                ? const Padding(padding: EdgeInsets.only(left: 8, right: 8))
                : null,
            prefixIconConstraints:
                const BoxConstraints(minHeight: 24, minWidth: 24),
            contentPadding: const EdgeInsets.symmetric(horizontal: 10)),
      ),
    );
  }

  static forgot(
      {required VoidCallback callback,
      required String text,
      FontWeight? fontWeight,
      double? fontsize}) {
    return TextButton(
        onPressed: callback,
        child: Text(
          text,
          style: TextStyle(
              fontWeight: fontWeight ?? FontWeight.w500,
              fontSize: fontsize ?? 14,
              color: const Color(0xff3797EF)),
        ));
  }

  static customline(
      {required String text,
      FontWeight? fontWeight,
      required double fontsize,
      Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Text(
        text,
        style: TextStyle(
            fontWeight: fontWeight ?? FontWeight.w400,
            fontSize: fontsize,
            color: color ?? const Color(0xffffffff)),
      ),
    );
  }

  static customButtons(
      {required VoidCallback callback,
      required String buttonName,
      Color? color,
      Icon? icon}) {
    return Container(
      width: 343,
      height: 44,
      decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(10)),
      child: ElevatedButton(
          onPressed: () {
            callback();
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: color ?? const Color(0xff121212),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10))),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  icon!,
                  const SizedBox(
                    width: 8,
                  )
                ],
                Text(
                  buttonName,
                  style:
                      const TextStyle(fontSize: 14, color: Color(0xffffffff)),
                ),
              ],
            ),
          )),
    );
  }

  static Widget orDivider({String text = 'or'}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Expanded(
          child: Divider(
            color: Colors.grey,
            thickness: 2,
            endIndent: 15,
          ),
        ),
        Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 20),
        ),
        const Expanded(
          child: Divider(
            color: Colors.grey,
            thickness: 2,
            indent: 15,
          ),
        ),
      ],
    );
  }

  static customBox({
    required String text,
    FontWeight? fontWeight,
    double? font,
    Image? image,
    double? width,
  }) {
    return Container(
        height: 32,
        width: width,
        decoration: BoxDecoration(
            color: Colors.black,
            border: Border.all(color: Colors.black38, width: 1),
            borderRadius: BorderRadius.circular(5)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (image != null) ...[
              image!,
            ],
            const SizedBox(
              width: 5,
            ),
            Text(text)
          ],
        ));
  }
}
