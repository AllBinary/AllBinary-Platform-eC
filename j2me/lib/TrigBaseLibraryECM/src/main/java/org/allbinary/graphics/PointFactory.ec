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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GPoint"

public class PointFactory : JObject
{
public:
   GPoint ZERO_ZERO;

   void jfields_PointFactory()
   {
    this.ZERO_ZERO = this.createXYZ(0, 0, 0);
   }
   virtual void init()
   {
   }
   PointFactory jinit_PointFactory_0()
   {
      jinit_JObject_0();
      jfields_PointFactory();
      {
      }
      return this;
   }
   virtual GPoint createXY(int x, int y)
   {
        return (GPoint { }).jinit_GPoint_3(x, y, 0);
   }
   virtual GPoint createXYZ(int x, int y, int z)
   {
        return (GPoint { }).jinit_GPoint_3(x, y, z);
   }
};

PointFactory PointFactory_instance;

void PointFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PointFactory_instance = (PointFactory { }).jinit_PointFactory_0();
}

PointFactory PointFactory_getInstance()
{
        return (PointFactory_jclinit(), PointFactory_instance);
}


