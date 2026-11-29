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
// package org.allbinary.data
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonSeps"
import "StringValidationUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "Tokenizer"
import "StringMaker"

public class CamelCaseUtil : JObject
{
public:
   CommonSeps commonSeps;

   void jfields_CamelCaseUtil()
   {
    this.commonSeps = CommonSeps_getInstance();
   }

   CamelCaseUtil jinit_CamelCaseUtil_0()
   {
      jinit_JObject_0();
      jfields_CamelCaseUtil();
      return this;
   }
   virtual JString getAsCamelCase(JString string, StringMaker stringBuilder)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      JString jtemp4;
        StringValidationUtil stringValidationUtil;
        BasicArrayList list;
        Tokenizer tokenizer;
        int size;
        JString word;
        stringValidationUtil = StringValidationUtil_getInstance();
        stringBuilder.delete_(0, stringBuilder.length());
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        tokenizer = (Tokenizer { }).jinit_Tokenizer_1(this.commonSeps.UNDERSCORE);
        tokenizer.getTokensFromString(string, list);
        size = list.size();
        word = null;
        { int i; for (i = 0; i < size; i++) {
            word = ((JString)(list.get_(i)));
            jtemp4 = word.substring_1(1);
            jtemp3 = (StringMaker { }).jinit_StringMaker_0();
            jtemp2 = jtemp3.appendchar(Character_toUpperCase(word.charAt(0)));
            jtemp1 = jtemp2.append(jtemp4.toLowerCase());
            word = (stringValidationUtil.isEmpty(word) ? word : jtemp1.toString());
            stringBuilder.append(word);
        } }
        return stringBuilder.toString();
   }
};

CamelCaseUtil CamelCaseUtil_instance;

void CamelCaseUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CamelCaseUtil_instance = (CamelCaseUtil { }).jinit_CamelCaseUtil_0();
}

CamelCaseUtil CamelCaseUtil_getInstance()
{
        return (CamelCaseUtil_jclinit(), CamelCaseUtil_instance);
}


