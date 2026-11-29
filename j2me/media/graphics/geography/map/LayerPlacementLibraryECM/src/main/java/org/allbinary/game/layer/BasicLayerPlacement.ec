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
import "LayerPlacementType"

public class BasicLayerPlacement : JObject
{
public:
   LayerPlacementType layerType;
   int width;
   int height;
   BasicLayerPlacement jinit_BasicLayerPlacement_3(LayerPlacementType layerType, int width, int height)
   {
      jinit_JObject_0();
      {
        this.layerType = layerType;
        this.width = width;
        this.height = height;
      }
      return this;
   }
   virtual int getWidth()
   {
        return this.width;
   }
   virtual int getHeight()
   {
        return this.height;
   }
   virtual LayerPlacementType getLayerType()
   {
        return this.layerType;
   }
   virtual void setLayerType(LayerPlacementType layerType)
   {
        this.layerType = layerType;
   }
};


void BasicLayerPlacement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


