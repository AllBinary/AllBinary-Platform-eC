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
// package org.allbinary.game.tracking
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayerCircularPool"

public class GenericTrackingLayerCircularStaticPool : AllBinaryLayerCircularPool
{
public:
   GenericTrackingLayerCircularStaticPool jinit_GenericTrackingLayerCircularStaticPool_0()
   {
      jinit_AllBinaryLayerCircularPool_0();
      {
      }
      return this;
   }
};

GenericTrackingLayerCircularStaticPool GenericTrackingLayerCircularStaticPool_SINGLETON;

void GenericTrackingLayerCircularStaticPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GenericTrackingLayerCircularStaticPool_SINGLETON = (GenericTrackingLayerCircularStaticPool { }).jinit_GenericTrackingLayerCircularStaticPool_0();
}

GenericTrackingLayerCircularStaticPool GenericTrackingLayerCircularStaticPool_getInstance()
{
        return (GenericTrackingLayerCircularStaticPool_jclinit(), GenericTrackingLayerCircularStaticPool_SINGLETON);
}


