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
// package org.allbinary.business.installer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HashMap"

public class Portion : JObject
{
public:
   Integer current;
   Integer total;
   Portion jinit_Portion_1(HashMap hashMap)
   {
      jinit_JObject_0();
      {
        this.current = ((Integer)(hashMap.get_(JR_lit("current"))));
        this.total = ((Integer)(hashMap.get_(JR_lit("total"))));
      }
      return this;
   }
   virtual Integer getCurrent()
   {
        return this.current;
   }
   virtual Integer getTotal()
   {
        return this.total;
   }
};


void Portion_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


