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
// package org.allbinary.util
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListS"
import "ForcedLogUtil"

public class ImmutableBasicArrayList : BasicArrayListS
{
public:
   JString name;
   ImmutableBasicArrayList jinit_ImmutableBasicArrayList_2(JString name, int size)
   {
      {
        jinit_BasicArrayListS_1(size);
        this.name = name;
      }
      return this;
   }
   virtual bool add(JObject e)
   {
        ForcedLogUtil_log(this.name, this);
        return true;
   }
   virtual void addAt(int index, JObject element)
   {
        ForcedLogUtil_log(this.name, this);
   }
   virtual JString toString()
   {
        return this.name;
   }
};


void ImmutableBasicArrayList_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


