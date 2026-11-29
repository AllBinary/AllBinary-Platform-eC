/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item.validation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ValidatorBase"
import "ABTextFieldItem"
import "BooleanFactory"
import "BasicArrayListD"
import "BasicArrayList"
import "StringMaker"

public class TextFieldItemValidator : ValidatorBase
{
public:
   ABTextFieldItem textFieldItem;
   int min;
   int max;
   bool allowOnEmpty;
   TextFieldItemValidator jinit_TextFieldItemValidator_4(ABTextFieldItem textFieldItem, int min, int max, bool allowOnEmpty)
   {
      jinit_ValidatorBase_0();
      {
        this.textFieldItem = textFieldItem;
        this.min = min;
        this.max = max;
        this.allowOnEmpty = allowOnEmpty;
      }
      return this;
   }
   virtual Boolean isValid()
   {
        BooleanFactory booleanFactory;
        Boolean result;
        JString string;
        int textLength;
        booleanFactory = BooleanFactory_getInstance();
        result = booleanFactory.TRUE;
        string = this.textFieldItem.getString();
        textLength = string.length();
        if ((textLength == 0 && this.allowOnEmpty) || textLength > this.min && textLength < this.max) {
        } else {
            if (textLength < this.min) {
                result = booleanFactory.FALSE;
            } else if (textLength > this.max) {
                result = booleanFactory.FALSE;
            }
        }
        return result;
   }
   virtual BasicArrayList toList()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        BasicArrayList list;
        JString string;
        int textLength;
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        string = this.textFieldItem.getString();
        textLength = string.length();
        if (textLength > this.min && textLength < this.max) {
        } else {
            JString label;
            JString name;
            label = this.textFieldItem.getLabel();
            name = label.substring_2(0, label.length() - 2);
            if (textLength < this.min) {
                jtemp6 = (StringMaker { }).jinit_StringMaker_0();
                jtemp5 = jtemp6.append(name);
                jtemp4 = jtemp5.append(JR_lit(" is to short"));
                list.add(jtemp4.toString());
            } else if (textLength > this.max) {
                jtemp3 = (StringMaker { }).jinit_StringMaker_0();
                jtemp2 = jtemp3.append(name);
                jtemp1 = jtemp2.append(JR_lit(" is to long"));
                list.add(jtemp1.toString());
            }
        }
        return list;
   }
};


void TextFieldItemValidator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


