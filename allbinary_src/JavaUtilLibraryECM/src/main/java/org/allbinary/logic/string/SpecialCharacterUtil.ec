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
import "CommonSeps"
import "CommonPhoneStrings"
import "StringUtil"
import "StdUtil"
import "HashMap"
import "MathData"
import "AbPathData"

public class SpecialCharacterUtil : JObject
{
public:

   SpecialCharacterUtil jinit_SpecialCharacterUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void SpecialCharacterUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

HashMap SpecialCharacterUtil_getHashMap()
{
      StdUtil jtemp1;
      MathData jtemp2;
      AbPathData jtemp3;
      AbPathData jtemp4;
        CommonSeps commonSeps;
        CommonPhoneStrings commonPhoneStrings;
        StringUtil stringUtil;
        HashMap hashMap;
        commonSeps = CommonSeps_getInstance();
        commonPhoneStrings = CommonPhoneStrings_getInstance();
        stringUtil = StringUtil_getInstance();
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        hashMap.put(JR_lit("!"), stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit("@"), stringUtil.EMPTY_STRING);
        hashMap.put(commonPhoneStrings.POUND, stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit("$"), stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit("%"), stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit("^"), stringUtil.EMPTY_STRING);
        hashMap.put(commonSeps.AMPERSAND, stringUtil.EMPTY_STRING);
        hashMap.put(commonPhoneStrings.STAR, stringUtil.EMPTY_STRING);
        hashMap.put(commonSeps.PARENTHESIS_OPEN, stringUtil.EMPTY_STRING);
        hashMap.put(commonSeps.PARENTHESIS_CLOSE, stringUtil.EMPTY_STRING);
        hashMap.put(commonSeps.DASH, stringUtil.EMPTY_STRING);
        hashMap.put(commonSeps.UNDERSCORE, stringUtil.EMPTY_STRING);
        jtemp2 = MathData_getInstance();
        hashMap.put(jtemp2.PLUS, stringUtil.EMPTY_STRING);
        hashMap.put(commonSeps.EQUALS, stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit("\\"), stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit("|"), stringUtil.EMPTY_STRING);
        jtemp3 = AbPathData_getInstance();
        hashMap.put(jtemp3.EXTENSION_SEP, stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit(","), stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit("<"), stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit(">"), stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit("?"), stringUtil.EMPTY_STRING);
        jtemp4 = AbPathData_getInstance();
        hashMap.put(jtemp4.SEPARATOR, stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit("~"), stringUtil.EMPTY_STRING);
        hashMap.put(JR_lit("`"), stringUtil.EMPTY_STRING);
        return hashMap;
}


