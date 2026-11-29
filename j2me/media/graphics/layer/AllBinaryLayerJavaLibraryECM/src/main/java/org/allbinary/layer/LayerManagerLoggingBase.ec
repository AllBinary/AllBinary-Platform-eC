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
// package org.allbinary.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayer"
import "LayerManager"

public class LayerManagerLoggingBase : JObject
{
public:

   LayerManagerLoggingBase jinit_LayerManagerLoggingBase_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void append(AllBinaryLayer layerInterface)
   {
   }
   virtual void appendAt(AllBinaryLayer layerInterface, int index)
   {
   }
   virtual void remove(AllBinaryLayer layerInterface)
   {
   }
   virtual void removeResult(LayerManager layerManager, AllBinaryLayer layerInterface, bool result)
   {
   }
   virtual void clear()
   {
   }
};


void LayerManagerLoggingBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


