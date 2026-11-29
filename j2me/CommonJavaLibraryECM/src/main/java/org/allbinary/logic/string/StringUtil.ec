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

public class StringUtil : JObject
{
public:
   JString INIT_STRING;
   JString NULL_STRING;
   JString EMPTY_STRING;
   JString * ONE_EMPTY_STRING_ARRAY;
   JString * * ONE_EMPTY_STRING_ARRAY_OF_ARRAYS;
   JString * stringArray;

   void jfields_StringUtil()
   {
    this.INIT_STRING = JString_copy(JR_lit(""));
    this.NULL_STRING = JR_lit("null");
    this.EMPTY_STRING = JR_lit("");
    this.ONE_EMPTY_STRING_ARRAY = ((JString *) JR_arrayOfRef(1, this.EMPTY_STRING));
    this.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = ((JString * *) JR_newArray2(sizeof(JString), 2, 0, 0));
    this.stringArray = ((JString *) JR_newArray(sizeof(JString), 0));
   }
   StringUtil jinit_StringUtil_0()
   {
      jinit_JObject_0();
      jfields_StringUtil();
      {
      }
      return this;
   }
   virtual JString getNonNull(JString string)
   {
        return string;
   }
   virtual JString * getArrayInstance()
   {
        return this.stringArray;
   }
   virtual int count(JString string, uint16 aChar)
   {
        int count;
        int size;
        count = 0;
        size = string.length();
        { int index; for (index = 0; index < size; index++) {
            if (string.charAt(index) == aChar) {
                count++;
            }
        } }
        return count;
   }
   virtual JString toString1(JObject anyType)
   {
        if (anyType != null) {
            return anyType.toString();
        } else {
            return this.NULL_STRING;
        }
   }
};

StringUtil StringUtil_instance;

void StringUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StringUtil_instance = (StringUtil { }).jinit_StringUtil_0();
}

StringUtil StringUtil_getInstance()
{
        return (StringUtil_jclinit(), StringUtil_instance);
}


