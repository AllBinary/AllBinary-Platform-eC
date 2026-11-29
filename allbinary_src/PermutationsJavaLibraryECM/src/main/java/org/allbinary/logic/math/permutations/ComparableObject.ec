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
// package org.allbinary.logic.math.permutations
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TsUtil"

public class ComparableObject : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Comparable") || JObject::jimplements(jname);
   }

   ComparableObject jinit_ComparableObject_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual int compareTo(JObject anyType)
   {
      TsUtil jtemp1;
      TsUtil jtemp2;
      TsUtil jtemp3;
      TsUtil jtemp4;
        jtemp1 = TsUtil_getInstance();
        jtemp2 = TsUtil_getInstance();
        if (jtemp1.hashCode1(this) < jtemp2.hashCode1(anyType)) {
            return -1;
        } else if (jtemp3.hashCode1(this) > jtemp4.hashCode1(anyType)) {
            return 1;
        }
        return 0;
   }
};


void ComparableObject_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


