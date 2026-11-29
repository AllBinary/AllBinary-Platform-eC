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
import "DirectionFactory"

public class LayerPlacementTypeFactory : JObject
{
public:
   LayerPlacementType MAP;
   LayerPlacementType LEFT;
   LayerPlacementType DOWN;
   LayerPlacementType UP;
   LayerPlacementType RIGHT;

   void jfields_LayerPlacementTypeFactory()
   {
      DirectionFactory jtemp1;
      DirectionFactory jtemp2;
      DirectionFactory jtemp3;
      DirectionFactory jtemp4;
    this.MAP = (LayerPlacementType { }).jinit_LayerPlacementType_1((Integer_jclinit(), Integer_MAX_VALUE));
    jtemp1 = DirectionFactory_getInstance();
    this.LEFT = (LayerPlacementType { }).jinit_LayerPlacementType_1(jtemp1.LEFT.getValue());
    jtemp2 = DirectionFactory_getInstance();
    this.DOWN = (LayerPlacementType { }).jinit_LayerPlacementType_1(jtemp2.DOWN.getValue());
    jtemp3 = DirectionFactory_getInstance();
    this.UP = (LayerPlacementType { }).jinit_LayerPlacementType_1(jtemp3.UP.getValue());
    jtemp4 = DirectionFactory_getInstance();
    this.RIGHT = (LayerPlacementType { }).jinit_LayerPlacementType_1(jtemp4.RIGHT.getValue());
   }

   LayerPlacementTypeFactory jinit_LayerPlacementTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_LayerPlacementTypeFactory();
      return this;
   }
};

LayerPlacementTypeFactory LayerPlacementTypeFactory_instance;

void LayerPlacementTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LayerPlacementTypeFactory_instance = (LayerPlacementTypeFactory { }).jinit_LayerPlacementTypeFactory_0();
}

LayerPlacementTypeFactory LayerPlacementTypeFactory_getInstance()
{
        return (LayerPlacementTypeFactory_jclinit(), LayerPlacementTypeFactory_instance);
}


