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
// package org.allbinary.game.ag.layer.weapon.mine
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayerFactoryInterface"
import "ViewPositionFactoryInterface"
import "MineLayer"
import "AllBinaryLayer"

public class MineLayerFactory : JObject
{
public:
   JObject viewPositionFactoryInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinaryLayerFactoryInterface") || JObject::jimplements(jname);
   }
   MineLayerFactory jinit_MineLayerFactory_1(JObject viewPositionFactoryInterface)
   {
      jinit_JObject_0();
      {
        this.viewPositionFactoryInterface = viewPositionFactoryInterface;
      }
      return this;
   }
   virtual AllBinaryLayer getInstance()
   {
        return (MineLayer { }).jinit_MineLayer_1(((ViewPositionBase)((void * (*)(void *))JR_method(this.viewPositionFactoryInterface, "getInstance"))(this.viewPositionFactoryInterface)));
   }
};


void MineLayerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


