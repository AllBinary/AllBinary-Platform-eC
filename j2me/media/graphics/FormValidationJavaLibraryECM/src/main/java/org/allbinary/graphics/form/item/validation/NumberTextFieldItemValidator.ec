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
import "SmallIntegerSingletonFactory"
import "StringMaker"

public class NumberTextFieldItemValidator : ValidatorBase
{
public:
   ABTextFieldItem textFieldItem;
   int min;
   int max;
   int maxChars;
   NumberTextFieldItemValidator jinit_NumberTextFieldItemValidator_4(ABTextFieldItem textFieldItem, int maxChars, int min, int max)
   {
      jinit_ValidatorBase_0();
      {
        this.textFieldItem = textFieldItem;
        this.min = min;
        this.max = max;
        this.maxChars = maxChars;
      }
      return this;
   }
   virtual Boolean isNumberValid(Integer value)
   {
      BooleanFactory jtemp1;
        jtemp1 = BooleanFactory_getInstance();
        return jtemp1.TRUE;
   }
   virtual BasicArrayList toNumberVector(Integer value)
   {
        return (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   virtual Boolean isValid()
   {
      BooleanFactory jtemp2;
      BooleanFactory jtemp3;
      BooleanFactory jtemp4;
      BooleanFactory jtemp5;
        Boolean result;
        JString string;
        int textLength;
        jtemp2 = BooleanFactory_getInstance();
        result = jtemp2.TRUE;
        string = this.textFieldItem.getString();
        textLength = string.length();
        if (textLength > 0 && textLength < this.maxChars) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                Integer_parseInt_1(this.textFieldItem.getString());
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(NumberFormatException))) {
                NumberFormatException e = (NumberFormatException)jcaught1;
                jtemp5 = BooleanFactory_getInstance();
                result = jtemp5.FALSE;
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
        } else {
            if (textLength < 1) {
                jtemp4 = BooleanFactory_getInstance();
                result = jtemp4.FALSE;
            } else if (textLength > this.maxChars) {
                jtemp3 = BooleanFactory_getInstance();
                result = jtemp3.FALSE;
            }
        }
        return result;
   }
   virtual BasicArrayList toList()
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
        BasicArrayList list;
        JString string;
        int textLength;
        JString label;
        JString name;
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        StringMaker stringMaker;
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        string = this.textFieldItem.getString();
        textLength = string.length();
        label = this.textFieldItem.getLabel();
        name = label.substring_2(0, label.length() - 2);
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        if (textLength > 0 && textLength < this.maxChars) {
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                Integer number;
                number = smallIntegerSingletonFactory.createInstance(Integer_parseInt_1(this.textFieldItem.getString()));
                if (number.intValue() > this.min) {
                    stringMaker.delete_(0, stringMaker.length());
                    jtemp13 = stringMaker.append(name);
                    jtemp12 = jtemp13.append(JR_lit(" is to small"));
                    list.add(jtemp12.toString());
                } else if (number.intValue() > this.max) {
                    stringMaker.delete_(0, stringMaker.length());
                    jtemp11 = stringMaker.append(name);
                    jtemp10 = jtemp11.append(JR_lit(" is to large"));
                    list.add(jtemp10.toString());
                }
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(NumberFormatException))) {
                NumberFormatException e = (NumberFormatException)jcaught2;
                stringMaker.delete_(0, stringMaker.length());
                jtemp15 = stringMaker.append(name);
                jtemp14 = jtemp15.append(JR_lit(" is not a number"));
                list.add(jtemp14.toString());
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
        } else {
            if (textLength < 1) {
                stringMaker.delete_(0, stringMaker.length());
                jtemp9 = stringMaker.append(name);
                jtemp8 = jtemp9.append(JR_lit(" is to short"));
                list.add(jtemp8.toString());
            } else if (textLength > this.maxChars) {
                stringMaker.delete_(0, stringMaker.length());
                jtemp7 = stringMaker.append(name);
                jtemp6 = jtemp7.append(JR_lit(" is to long"));
                list.add(jtemp6.toString());
            }
        }
        return list;
   }
};


void NumberTextFieldItemValidator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


