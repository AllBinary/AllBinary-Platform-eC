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
// package org.allbinary.logic.util.queue
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"

public class BasicQueue : JObject
{
public:
   BasicArrayList queueVector;

   void jfields_BasicQueue()
   {
    this.queueVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   BasicQueue jinit_BasicQueue_0()
   {
      jinit_JObject_0();
      jfields_BasicQueue();
      {
      }
      return this;
   }
   virtual bool offer(JObject anyType)
   {
        this.queueVector.add(anyType);
        return true;
   }
   virtual void remove(JObject anyType)
   {
        this.queueVector.remove(anyType);
   }
   virtual JObject removeLast()
   {
        JObject anyType;
        anyType = this.queueVector.get_(this.queueVector.size() - 1);
        this.queueVector.remove(anyType);
        return anyType;
   }
};


void BasicQueue_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


