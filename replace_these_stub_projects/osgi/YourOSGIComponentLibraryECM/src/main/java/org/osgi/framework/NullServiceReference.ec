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
// package org.osgi.framework
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "StringUtil"

public class NullServiceReference : JObject
{
public:

   NullServiceReference jinit_NullServiceReference_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getProperty(JString key)
   {
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        return jtemp1.NULL_OBJECT;
   }
   virtual JString * getPropertyKeys()
   {
      StringUtil jtemp2;
        jtemp2 = StringUtil_getInstance();
        return jtemp2.getArrayInstance();
   }
   virtual int compareTo(JObject o)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void NullServiceReference_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


