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
// package org.allbinary.logic.java.bool
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TsUtil"
import "StringValidationUtil"
import "BooleanFactory"
import "StringMaker"

public class BooleanUtil : JObject
{
public:
   TsUtil tsUtil;

   void jfields_BooleanUtil()
   {
    this.tsUtil = TsUtil_getInstance();
   }
   BooleanUtil jinit_BooleanUtil_0()
   {
      jinit_JObject_0();
      jfields_BooleanUtil();
      {
      }
      return this;
   }
   virtual bool getFromString(JString booleanString)
   {
        StringValidationUtil stringValidationUtil;
        BooleanFactory booleanFactory;
        JString booleanStringLowerCase;
        stringValidationUtil = StringValidationUtil_getInstance();
        booleanFactory = BooleanFactory_getInstance();
        if (stringValidationUtil.isEmpty(booleanString)) {
            return false;
        }
        booleanStringLowerCase = booleanString.toLowerCase();
        if (this.tsUtil.compareTo(booleanStringLowerCase, booleanFactory.TRUE_STRING) == 0) {
            return true;
        } else if (this.tsUtil.compareTo(booleanStringLowerCase, booleanFactory.FALSE_STRING) == 0) {
            return false;
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Invalid booleanString - Must be true or false")));
        }
   }
   virtual bool isStringBoolean(JString booleanString)
   {
        BooleanFactory booleanFactory;
        JString booleanStringLowerCase;
        booleanFactory = BooleanFactory_getInstance();
        booleanStringLowerCase = booleanString.toLowerCase();
        if (booleanStringLowerCase.compareTo(booleanFactory.TRUE_STRING) == 0 || booleanStringLowerCase.compareTo(booleanFactory.FALSE_STRING) == 0) {
            return true;
        }
        return false;
   }
   virtual JString toStringFromBooleanArray(bool * booleanArray)
   {
        StringMaker stringMaker;
        int size;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        size = JR_len(booleanArray);
        { int index; for (index = 0; index < size; index++) {
            stringMaker.appendboolean(booleanArray[JR_index((void *)(booleanArray), index)]);
        } }
        return stringMaker.toString();
   }
};

BooleanUtil BooleanUtil_instance;

void BooleanUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BooleanUtil_instance = (BooleanUtil { }).jinit_BooleanUtil_0();
}

BooleanUtil BooleanUtil_getInstance()
{
        return (BooleanUtil_jclinit(), BooleanUtil_instance);
}


