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
// package org.allbinary.logic.control.sort
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Comparator"

public class StringComparator : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Comparator") || JObject::jimplements(jname);
   }
   StringComparator jinit_StringComparator_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual int compare(JObject anyType, JObject object2)
   {
        JString string;
        JString string2;
        string = ((JString)(anyType));
        string2 = ((JString)(object2));
        return string.compareTo(string2);
   }
};


void StringComparator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


