/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.logic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

//ActualPlatform
public class NullUtil : JObject
{
public:
   JObject NULL_OBJECT;
   JClass NULL_CLASS;
   JObject * NULL_OBJECT_ARRAY;
   uint16 * NULL_CHAR_ARRAY;
   char * NULL_BYTE_ARRAY;
   short * * NULL_SHORT_ARRAY_ARRAY;
   int * NULL_INT_ARRAY;
   int * * NULL_INT_ARRAY_ARRAY;
   int * * * NULL_INT_ARRAY_ARRAY_ARRAY;
   float * NULL_FLOAT_ARRAY;

   void jfields_NullUtil()
   {
    this.NULL_OBJECT = (JObject { }).jinit_JObject_0();
    this.NULL_CLASS = JR_getClass(this.NULL_OBJECT);
    this.NULL_OBJECT_ARRAY = ((JObject *) JR_newArray(sizeof(JObject), 0));
    this.NULL_CHAR_ARRAY = ((uint16 *) JR_newArray(sizeof(uint16), 0));
    this.NULL_BYTE_ARRAY = ((char *) JR_newArray(sizeof(char), 0));
    this.NULL_SHORT_ARRAY_ARRAY = ((short * *) JR_newArray2(sizeof(short), 2, 0, 0));
    this.NULL_INT_ARRAY = ((int *) JR_newArray(sizeof(int), 0));
    this.NULL_INT_ARRAY_ARRAY = ((int * *) JR_newArray2(sizeof(int), 2, 0, 0));
    this.NULL_INT_ARRAY_ARRAY_ARRAY = ((int * * *) JR_newArray3(sizeof(int), 0, 0, 0));
    this.NULL_FLOAT_ARRAY = ((float *) JR_newArray(sizeof(float), 0));
   }

   NullUtil jinit_NullUtil_0()
   {
      jinit_JObject_0();
      jfields_NullUtil();
      return this;
   }
};

NullUtil NullUtil_instance;

void NullUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullUtil_instance = (NullUtil { }).jinit_NullUtil_0();
}

NullUtil NullUtil_getInstance()
{
        return (NullUtil_jclinit(), NullUtil_instance);
}


