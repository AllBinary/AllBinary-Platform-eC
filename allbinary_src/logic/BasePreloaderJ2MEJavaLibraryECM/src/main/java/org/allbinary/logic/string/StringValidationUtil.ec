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
// package org.allbinary.logic.string
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "TsUtil"

public class StringValidationUtil : JObject
{
public:
   StringUtil stringUtil;
   TsUtil tsUtil;

   void jfields_StringValidationUtil()
   {
    this.stringUtil = StringUtil_getInstance();
    this.tsUtil = TsUtil_getInstance();
   }
   StringValidationUtil jinit_StringValidationUtil_0()
   {
      jinit_JObject_0();
      jfields_StringValidationUtil();
      {
      }
      return this;
   }
   virtual bool containsSpaces(JString value)
   {
        if (value.indexOfChar_1(((uint16) ' ')) >= 0) {
            return true;
        }
        return false;
   }
   virtual bool isNumber(JString value)
   {
        int numberOfDecimalPoints;
        numberOfDecimalPoints = 0;
        { int index; for (index = 0; index < value.length(); index++) {
            uint16 digit;
            digit = value.charAt(index);
            if (!this.isNumberFromChar(digit) && digit != ((uint16) '.')) {
                return false;
            }
            if (digit == ((uint16) '.')) {
                numberOfDecimalPoints++;
                if (numberOfDecimalPoints > 1) {
                    return false;
                }
            }
        } }
        return true;
   }
   virtual bool isNumberFromChar(uint16 digit)
   {
        if (digit != ((uint16) '0') && digit != ((uint16) '1') && digit != ((uint16) '2') && digit != ((uint16) '3') && digit != ((uint16) '4') && digit != ((uint16) '5') && digit != ((uint16) '6') && digit != ((uint16) '7') && digit != ((uint16) '8') && digit != ((uint16) '9')) {
            return false;
        }
        return true;
   }
   virtual bool isValidRequired(JString value, int min, int max)
   {
        if (value.length() < min || value.length() > max) {
            return false;
        }
        return true;
   }
   virtual bool isValidRequiredNumber(JString value, int min, int max)
   {
        if (this.isEmpty(value) || value.length() < min || value.length() > max) {
            return false;
        }
        if (!this.isNumber(value)) {
            return false;
        }
        return true;
   }
   virtual bool isValidNotRequired(JString value, int min, int max)
   {
        if (value.length() > 0) {
            if (value.length() < min || value.length() > max) {
                return false;
            }
        }
        return true;
   }
   virtual bool isValidNotRequiredNumber(JString value, int min, int max)
   {
        if (value.length() > 0) {
            if (this.tsUtil.compareTo(value, this.stringUtil.NULL_STRING) == 0 || value.length() < min || value.length() > max) {
                return false;
            }
            if (!this.isNumber(value)) {
                return false;
            }
        }
        return true;
   }
   virtual bool isEmpty(JString string)
   {
        if (this.tsUtil.compareTo(string, this.stringUtil.NULL_STRING) != 0 && this.tsUtil.compareTo(string, this.stringUtil.EMPTY_STRING) != 0) {
            return false;
        } else {
            return true;
        }
   }
};

StringValidationUtil StringValidationUtil_instance;

void StringValidationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StringValidationUtil_instance = (StringValidationUtil { }).jinit_StringValidationUtil_0();
}

StringValidationUtil StringValidationUtil_getInstance()
{
        return (StringValidationUtil_jclinit(), StringValidationUtil_instance);
}


