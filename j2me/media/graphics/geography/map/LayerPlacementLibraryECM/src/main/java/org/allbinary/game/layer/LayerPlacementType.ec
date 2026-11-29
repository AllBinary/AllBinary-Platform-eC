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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class LayerPlacementType : JObject
{
public:
   int type;
   LayerPlacementType jinit_LayerPlacementType_1(int type)
   {
      jinit_JObject_0();
      {
        this.type = type;
      }
      return this;
   }
   virtual int getType()
   {
        return this.type;
   }
   virtual void setType(int type)
   {
        this.type = type;
   }
};


void LayerPlacementType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


