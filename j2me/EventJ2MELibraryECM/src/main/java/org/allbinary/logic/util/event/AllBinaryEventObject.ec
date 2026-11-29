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
// package org.allbinary.logic.util.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"

public class AllBinaryEventObject : JObject
{
public:
   JObject source;
   AllBinaryEventObject jinit_AllBinaryEventObject_1(JObject anyType)
   {
      jinit_JObject_0();
      {
        this.source = anyType;
      }
      return this;
   }
   virtual JObject getSource()
   {
        return this.source;
   }
   virtual void setSource(JObject source)
   {
        this.source = source;
   }
};

AllBinaryEventObject AllBinaryEventObject_NULL_EVENT;

void AllBinaryEventObject_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   AllBinaryEventObject_NULL_EVENT = (AllBinaryEventObject { }).jinit_AllBinaryEventObject_1(jtemp1.NULL_OBJECT);
}


