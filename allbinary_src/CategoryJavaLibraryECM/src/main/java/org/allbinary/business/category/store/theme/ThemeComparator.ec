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
// package org.allbinary.business.category.store.theme
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Comparator"

public class ThemeComparator : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Comparator") || JObject::jimplements(jname);
   }
   ThemeComparator jinit_ThemeComparator_0()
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


void ThemeComparator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


