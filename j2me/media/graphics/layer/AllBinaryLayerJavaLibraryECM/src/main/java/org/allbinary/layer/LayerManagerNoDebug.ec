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
import "LayerManagerLoggingBase"

public class LayerManagerNoDebug : LayerManagerLoggingBase
{
public:

   LayerManagerNoDebug jinit_LayerManagerNoDebug_0()
   {
      jinit_LayerManagerLoggingBase_0();
      return this;
   }
};

LayerManagerNoDebug LayerManagerNoDebug_instance;

void LayerManagerNoDebug_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LayerManagerNoDebug_instance = (LayerManagerNoDebug { }).jinit_LayerManagerNoDebug_0();
}

LayerManagerNoDebug LayerManagerNoDebug_getInstance()
{
        return (LayerManagerNoDebug_jclinit(), LayerManagerNoDebug_instance);
}


