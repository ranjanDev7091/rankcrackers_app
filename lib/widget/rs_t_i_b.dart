import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rank_crackers/widget/styles/rs_style.dart';


class RSText extends StatelessWidget {
  String mTitle;
  TextAlign? textAlign;
  TextOverflow overflow;
  TextStyle? style;
  int? maxLine;
  bool mBold;
  double mSize;
  Color? color;
  bool? isBlink;
  RSText(this.mTitle,
      {this.textAlign,
      this.maxLine= 1 ,
      this.mBold = false,
      this.mSize = 14,
      this.color,
      this.overflow = TextOverflow.ellipsis,
      this.style,});
  @override
  Widget build(BuildContext context) {
    return Text(mTitle,maxLines: maxLine,textAlign: textAlign,style: style == null ? TStyle.f14_M.style : style,);
  }
}


class RSIText extends StatefulWidget {
  String hintText;
  String? valueText = "";
  Function()? onClick;
  Function()? onSubmit;
  Function()? onTap;
  Function(String)? onChanged;
  bool enabled;

  Widget? sufixIcon;
  TextEditingController? controller;
  bool isEditable;
  bool isUnderLine;
  TextInputType keyboardType;
  List<TextInputFormatter>? inputFormatters;
  int maxLines;
  int minLines;
  String? Function(String?)? validator;
  Widget? prefixIcon;
  bool showDefaultPrefixIcon;
  bool showDefaultSuffixIcon;
  double? hintTextSize;
  bool autofocus;
  bool obscureText;
  bool isPreSelectedTextMode;
  bool readOnly;
  int borderRadius;

  RSIText({
    required this.hintText,
    required this.valueText,
    this.onClick,
    this.hintTextSize,
    this.onChanged,
    this.borderRadius = 2,
    this.readOnly = false,
    this.sufixIcon,
    this.enabled = true,
    this.isEditable = true,
    this.isUnderLine = false,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.controller,
    this.maxLines = 1,
    this.minLines = 1,
    this.onSubmit,
    this.validator,
    this.showDefaultPrefixIcon = false,
    this.showDefaultSuffixIcon = false,
    this.prefixIcon,
    this.autofocus = false,
    this.obscureText = false,
    this.isPreSelectedTextMode = false,
    this.onTap,
  }) {
    controller ??= TextEditingController();

//it will make sure cursor is at the last position.
    if (valueText != null && valueText!.isNotEmpty) {
      print("NON BLANK CASE");
      controller!.value = TextEditingValue(
        text: valueText ?? "",
        selection: TextSelection.fromPosition(
          TextPosition(offset: valueText?.length ?? 0),
        ),
      );
    } else {
      print("BLANK CASE");
    }
  }
  @override
  _RSITextState createState() => _RSITextState();
}

class _RSITextState extends State<RSIText> {
  @override
  Widget build(BuildContext context) {
    print("TEXT :-> ${widget.controller!.text}");
    return IgnorePointer(
//key: Key(this.hintText),
      ignoring: !widget.isEditable,
      child: InkWell(
        onTap: widget.onClick,
        child: widget.maxLines == 1
            ? SizedBox(
          height: 40,
          child: TextFormField(
            obscureText: widget.obscureText,
            // focusNode: _focusNode,
            autofocus: widget.autofocus,
            readOnly: widget.readOnly,
            onFieldSubmitted: (value) => widget.onSubmit,
            onTap: widget.onTap,
            validator: widget.validator,
            minLines: this.widget.minLines,
            keyboardType: widget.maxLines > 1
                ? TextInputType.multiline
                : widget.keyboardType,
            controller: widget.controller,
            inputFormatters: this.widget.inputFormatters,
            maxLines: this.widget.maxLines,
            style: TextStyle(color: Colors.black),
            enabled: this.widget.enabled,
            onSaved: (v) {},
            onChanged: (query) {
              if (this.widget.onChanged != null) {
                this.widget.onChanged!(query);
              }
            },
            decoration: widget.isUnderLine
                ? InputDecoration(
              suffixIcon: this.widget.sufixIcon,
              hintText: this.widget.hintText,
              hintStyle: Theme.of(context).textTheme.bodySmall,
            )
                : RSStyle.rsDecoration(context,
                hintTextSize: widget.hintTextSize,
                showDefaultPrefixIcon: widget.showDefaultPrefixIcon,
                hint: this.widget.hintText,
                textSize: 14,
                isFilled: true,
                suffixIcon: this.widget.sufixIcon,
                fillColor: this.widget.isEditable
                    ? Colors.white
                    : Colors.grey.shade200,
                radius: widget.borderRadius.toDouble(),
                prefixIcon: this.widget.prefixIcon),
          ),
        )
            : TextFormField(
          obscureText: widget.obscureText,
          // focusNode: _focusNode,
          autofocus: widget.autofocus,
          readOnly: widget.readOnly,
          onTap: widget.onTap,
          validator: widget.validator,
          onFieldSubmitted: (value) => widget.onSubmit,

          minLines: this.widget.minLines,
          keyboardType: widget.maxLines > 1
              ? TextInputType.multiline
              : widget.keyboardType,
          controller: widget.controller,
          inputFormatters: this.widget.inputFormatters,
          maxLines: this.widget.maxLines,
          // style: TextStyle(color: Colors.black),
          style: TextStyle(color: Colors.black),
          enabled: this.widget.enabled,
          onSaved: (v) {},
          onChanged: (query) {
            if (this.widget.onChanged != null) {
              this.widget.onChanged!(query);
            }
          },
          decoration: widget.isUnderLine
              ? InputDecoration(
            suffixIcon: this.widget.sufixIcon,
            hintText: this.widget.hintText,
            hintStyle: Theme.of(context).textTheme.bodySmall,
          )
              : RSStyle.rsDecoration(context,
              hintTextSize: widget.hintTextSize,
              showDefaultPrefixIcon: widget.showDefaultPrefixIcon,
              hint: this.widget.hintText,
              textSize: 14,
              isFilled: true,
              suffixIcon: this.widget.sufixIcon,
              fillColor: Colors.white,
              radius: widget.borderRadius.toDouble(),
              prefixIcon: this.widget.prefixIcon),
        ),
      ),
    );
  }
}

class RSITextTBI extends StatefulWidget {
  String hintText;
  String? valueText = "";
  Function()? onClick;
  Function()? onSubmit;
  Function()? onTap;
  Function(String)? onChanged;
  bool enabled;

  Widget? sufixIcon;
  TextEditingController? controller;
  bool isEditable;
  bool isUnderLine;
  TextInputType keyboardType;
  List<TextInputFormatter>? inputFormatters;
  int maxLines;
  int minLines;
  String? Function(String?)? validator;
  Widget? prefixIcon;
  bool showDefaultPrefixIcon;
  bool showDefaultSuffixIcon;
  double? hintTextSize;
  bool autofocus;
  bool obscureText;
  bool isPreSelectedTextMode;
  bool readOnly;
  int borderRadius;

  RSITextTBI({
    required this.hintText,
    required this.valueText,
    this.onClick,
    this.hintTextSize,
    this.onChanged,
    this.borderRadius = 2,
    this.readOnly = false,
    this.sufixIcon,
    this.enabled = true,
    this.isEditable = true,
    this.isUnderLine = false,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.controller,
    this.maxLines = 1,
    this.minLines = 1,
    this.onSubmit,
    this.validator,
    this.showDefaultPrefixIcon = false,
    this.showDefaultSuffixIcon = false,
    this.prefixIcon,
    this.autofocus = false,
    this.obscureText = false,
    this.isPreSelectedTextMode = false,
    this.onTap,
  }) {
    controller ??= TextEditingController();

//it will make sure cursor is at the last position.
    if (valueText != null && valueText!.isNotEmpty) {
      print("NON BLANK CASE");
      controller!.value = TextEditingValue(
        text: valueText ?? "",
        selection: TextSelection.fromPosition(
          TextPosition(offset: valueText?.length ?? 0),
        ),
      );
    } else {
      print("BLANK CASE");
    }
    // controller.value = TextEditingValue(
    //   text: valueText ?? "",
    //   selection: TextSelection.fromPosition(
    //     TextPosition(offset: valueText?.length ?? 0),
    //   ),
    // );

//Enable this to show text field initially selected all text.
  }

  @override
  _CBTInputTextStateTBI createState() => _CBTInputTextStateTBI();
}

class _CBTInputTextStateTBI extends State<RSITextTBI> {
  @override
  Widget build(BuildContext context) {
    print("TEXT :-> ${widget.controller!.text}");
    return IgnorePointer(
//key: Key(this.hintText),
      ignoring: !widget.isEditable,
      child: InkWell(
        onTap: widget.onClick,
        child: widget.maxLines == 1
            ? SizedBox(
          height: 30,
          child: TextFormField(
            obscureText: widget.obscureText,
            // focusNode: _focusNode,
            autofocus: widget.autofocus,
            readOnly: widget.readOnly,
            onFieldSubmitted: (value) => widget.onSubmit,
            onTap: widget.onTap,
            validator: widget.validator,
            minLines: this.widget.minLines,
            keyboardType: widget.maxLines > 1
                ? TextInputType.multiline
                : widget.keyboardType,
            controller: widget.controller,
            inputFormatters: this.widget.inputFormatters,
            maxLines: this.widget.maxLines,
            style: TextStyle(color: Colors.black),
            enabled: this.widget.enabled,
            onSaved: (v) {},
            onChanged: (query) {
              if (this.widget.onChanged != null) {
                this.widget.onChanged!(query);
              }
            },
            decoration: widget.isUnderLine
                ? InputDecoration(
              suffixIcon: this.widget.sufixIcon,
              hintText: this.widget.hintText,
              hintStyle: Theme.of(context).textTheme.bodySmall,
            )
                : RSStyle.rsDecoration(context,
                hintTextSize: widget.hintTextSize,
                showDefaultPrefixIcon: widget.showDefaultPrefixIcon,
                hint: this.widget.hintText,
                textSize: 14,
                isFilled: true,
                suffixIcon: this.widget.sufixIcon,
                fillColor: this.widget.isEditable
                    ? Colors.white
                    : Colors.grey.shade200,
                radius: widget.borderRadius.toDouble(),
                prefixIcon: this.widget.prefixIcon),
          ),
        )
            : TextFormField(
          obscureText: widget.obscureText,
          // focusNode: _focusNode,
          autofocus: widget.autofocus,
          readOnly: widget.readOnly,
          onTap: widget.onTap,
          validator: widget.validator,
          onFieldSubmitted: (value) => widget.onSubmit,

          minLines: this.widget.minLines,
          keyboardType: widget.maxLines > 1
              ? TextInputType.multiline
              : widget.keyboardType,
          controller: widget.controller,
          inputFormatters: this.widget.inputFormatters,
          maxLines: this.widget.maxLines,
          style: TextStyle(color: Colors.black),
          enabled: this.widget.enabled,
          onSaved: (v) {},
          onChanged: (query) {
            if (this.widget.onChanged != null) {
              this.widget.onChanged!(query);
            }
          },
          decoration: widget.isUnderLine
              ? InputDecoration(
            suffixIcon: this.widget.sufixIcon,
            hintText: this.widget.hintText,
            hintStyle: Theme.of(context).textTheme.bodySmall,
          )
              : RSStyle.rsDecoration(context,
              hintTextSize: widget.hintTextSize,
              showDefaultPrefixIcon: widget.showDefaultPrefixIcon,
              hint: this.widget.hintText,
              textSize: 14,
              isFilled: true,
              suffixIcon: this.widget.sufixIcon,
              fillColor: Colors.white,
              radius: widget.borderRadius.toDouble(),
              prefixIcon: this.widget.prefixIcon),
        ),
      ),
    );
  }
}

class RSButton extends StatelessWidget {
  final Function() onPressed;
  final String text;
  final Color bgColor;
  final Color textColor;
  final TextStyle textStyle;
  final EdgeInsetsGeometry? padding;
  final Color borderColor;
  final bool isCross;

  const RSButton(
      {Key? key,
        required this.onPressed,
        required this.text,
        this.borderColor = Colors.black,
        this.padding,
        this.bgColor = Colors.white,
        this.textColor = Colors.white,
        required this.textStyle, this.isCross=false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: kMinInteractiveDimension * 0.9,
      padding: const EdgeInsets.all(2.0),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: padding,
          textStyle: textStyle,
          backgroundColor: bgColor ?? Theme.of(context).primaryColor,
          shape: RoundedRectangleBorder(
              side: BorderSide(color: borderColor ?? Colors.black87, width: 1, style: BorderStyle.solid),
              borderRadius: BorderRadius.circular(4)),
        ),
        onPressed: onPressed,
        child: Row(
          children: [
            SizedBox(width:10,),
          if(isCross) Icon(Icons.close,color:Colors.white,),
            SizedBox(width:10,),
            Text(
              text,
              style:textStyle,
            ),
          ],
        ),
      ),
    );
  }
}

class RSIconBtn extends StatelessWidget {
  Widget? child;
  Color? color;
  VoidCallback? onPress;

  RSIconBtn({this.child, this.color, this.onPress});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: EdgeInsets.zero,
      icon: Container(
        height: 25,
        width: 25,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          border: Border.all(color: color!, width: 0.5),
          color: Colors.white,
          shape: BoxShape.rectangle,
        ),
        child: child,
      ),
      onPressed: onPress,
    );
  }
}






